From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sun, 12 Apr 2020 06:23:14 +0000
Message-ID: <85026.c612570621@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-612570621
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My use case for this PR is to override the `apacheHttpd` argument... any thoughts on that one?
Hmm, those arguments have never been passed to the `generic` function to build a PHP package. So that shouldn't have changed.

My follow up question is: Has that ever worked? It feels like the way to do that is to do something like this:
```nix
(pkgs.callPackage <nixos/pkgs/development/interpreters/php> {
  apacheHttpd = pkgs.fooApacheHttpd;
  # ...
}).php74
```
With this PR I was kinda more expecting it to work with overriding attributes of the `generic` function such as `version` and `sha256`.

For example:
```nix
php.override {
  version = "7.3.2";
  sha256 = "0000000000000000000000000000000000000000000000000000";
}
```
But that doesn't seem to work for me:
```
error: anonymous function at /home/etu/code/nixpkgs/pkgs/development/interpreters/php/default.nix:4:1 called with unexpected argument 'version', at /home/etu/code/nixpkgs/lib/customisation.nix:133:63
```
But this to me indicates that @aanderse wish seems to work, because it seems to override the arguments to the `php/default.nix` file.

I can do for example the following:
```nix
php.override { writeText = writeScript; }
```
It gives me a new output, but it works the same, because `writeText` and `writeScript` is fairly similar. To me this indicates that the following should be possible on this branch:
```nix
php.override { apacheHttpd = fooDerivation; }
```
But at the same time
```nix
php.override { config.php.fpm = false; }
```
Seems to work fine, and that's how I thought people usually toggled flags for PHP? But I may be wrong here. And that worked even without this branch.

So to conclude: The only thing I don't know how to easily override is version and sha256 to build another version.
