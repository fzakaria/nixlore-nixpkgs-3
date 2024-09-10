From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Tue, 10 Sep 2024 11:09:38 +0000
Message-ID: <14671.c2340365408@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-2340365408
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Background on derivations

Before trying to fix this it is important to understand the two major kinds of derivations in Nix: In general derivations take some kind of input and run some command (typically a shell script) that produces some desired output.

If you’ve ever written a derivation before, it was most-likely a so-called fixed-**input** derivation: You can specify/use some arbitrary inputs and some (shell) command(s); once all the required inputs are available the Nix program will then run the specified command(s) are run it in an isolated build environment with access only to the used inputs (and, in particular no network access!) – the so-called “sandbox” you might have seen mentioned. The idea here is for fixed-input derivations we expect the command(s) basically just be some arbitrary-complex transformation from the given inputs to whatever output the command(s) result in. Notably *we do not need to specify what the output actually will be* since we know (within some minor margin of error) that it will essentially just be some alternate representation of the input.

The other major type of derivation is the so-called fixed-**output** derivation: Again you specify/use some arbitrary inputs and some (shell) command(s), but this time *you also specify the hash of the resulting output*. Unlike fixed-input derivations, fixed-output derivation are *not* run in a fully isolated environment and *can access the network* – there is no need to limit their inputs after all since we know there is only one possible output in may produce! Notably the `fetchFromGitHub` function produces a fixed-output derivation that downloads an archive from some GitHub URL from the internet; that means it may return essentially arbitrary data, however since you also need to specify the expected hash we know GitHub cannot lie to us and sometimes return something else.

# The currently suggested approach for Caddy plugins

If you look at the [current suggestion for external modules in Caddy](https://raw.githubusercontent.com/jpds/nixpkgs/caddy-external-plugins/pkgs/servers/caddy/default.nix), you can see that the `externalPlugins` attributes is used in only two places: `modBuildPhase` and `preBuild`; both of these simply patch the Caddy [main entry point](https://github.com/caddyserver/caddy/blob/master/cmd/caddy/main.go) in a special upstream-supported way to also reference any plugins you specify. (This is also what the [xcaddy](https://github.com/caddyserver/xcaddy) tool does internally.)

However this brings us to the actual problem in terms of NixPkgs packaging: All we did is add some references to these external plugins, we have not actually made their source code available locally at all! Since building Caddy itself uses a fixed-**input** derivation (see above) we’d now get errors as the Go tool attempts to download these dependencies from the internet – something a fixed-input derivation is not allowed to do.

The reason why the approach still kinda works is because we haven’t just patched the `preBuild` phase (which would result in the error mentioned above), but also the `modBuildPhase`: The `modBuildPhase` is fixed-**output** derivation (run before the fixed-input build phase) that uses the `go mod vendor` tool to download all the needed sources of all project dependencies and store them as derivation output – after patching the Caddy source code its list of dependencies includes both all the dependencies of Caddy itself, as well as all the dependencies of all the plugins it now uses!

There is a major inconvenience with this however: Since it’s a fixed-output derivation we had to specify the expected output hash of this step and this hash, the `vendorHash`, now covers both Caddy itself as well as all its added dependencies – and since users of the `externalPlugins` need to also specify an updated combined `vendorHash` this means that every time there is a minor update of Caddy in NixPkgs users’ systems will start encountering errors when upgrading!

# A potential solution

Basically, what we need to do is treat each Caddy plugin as its own separate Go project that we run `go mod vendor` for: One fixed-output derivation for Caddy itself (as is currently in NixPkgs), then one extra fixed-output derivation using `go mod vendor` for each Caddy plugin. This means that for each plugin we also need to specify its own `vendorHash` and source, in addition to the Go module path that is currently specified. After downloading each vendor directory separately as fixed-output derivations, we then need to then merge them using a fixed-input derivation and use that as Go vendor directory when building Caddy – I’m not aware of any official way to merge Go vendor directories, but reading https://go.dev/src/README.vendor it appears that just running `cp -r --reflink=auto "$PLUGIN_VENDOR_DIR" "$CADDY_VENDOR_DIR"` for every plugin may be enough to “merge” them.

It should be possible to do that last step as part of `configurePhase` of the main Caddy build even, as long as the result ends up in a directory called `vendor` inside the Caddy sources being built.

So in to total it would be something like this:

 1. For each plugin:
     1. Download its sources (using a `fetch*` function)
     2. Run `go mod vendor` and capture the result in a fixed-output derivation (write it to `$out`)
 2. When building Caddy:
     1. Merge all plugin vendor directories into `vendor/` during `postConfigure`
     2. Keep the part about patching Caddy in `preBuild`

… maybe, there are probably several catches and pitfalls. You’ll need to experiment to actually get it to work. (You can also look at the `buildGoModule` source code for inspiration: https://github.com/hsjobeki/nixpkgs/blob/ad513b9c4fdbdc2f48faafdc802817536cb9c9b6/pkgs/build-support/go/module.nix#L3:C1)

Good luck!

(@airone01 why :smile: ?)
