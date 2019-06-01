From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passthru.updateScript is a little hard to use
Date: Sat, 01 Jun 2019 23:32:34 +0000
Message-ID: <61935.c497985567@nixpkgs.nixlore.dev>
In-Reply-To: <61935@nixpkgs.nixlore.dev>
References: <61935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61935#issuecomment-497985567
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, wanted to reply sooner but did not have time and then forgot about this.

> `passthru.updateScript` is documented as being an executable file, but what's not immediately obvious is that this file is copied into the nix store and therefore if it does anything relative to its own location, that's not going to be very effective.

Yeah, this is something we are so accustomed that we do not even realize someone might not know that.

IMHO this feature of Nix makes sense to ensure consistency of build trees but benefits are dubious in case of single-file update scripts.

> Looking through the repo I found at least one script that appears to be broken by this behavior; namely, the `dwarf-fortress` update script writes to `$(dirname "$0")/game.json`, which presumably will fail if it's actually attempted because that path is going to be in the nix store when it really wants to write to the nixpkgs working copy.

Hmm, can confirm `nix-shell maintainers/scripts/update.nix --argstr path dwarf-fortress` produces an error. Apparently, it is a side effect of JSONification from https://github.com/NixOS/nixpkgs/pull/50977/files#diff-068de29b3fc79aa673d4a7f25f8ee9fbR142 Maybe we should stringify the paths there first.

> It would have been nice if `updateScript` had a mechanism by which the current directory could be set to the package's directory, but there's no existing means to do that. After some experimentation I determined that I could write something like the following:
>
> ```nix
> passthru.updateScript = writeScript "update-package" ''
>   #!${runtimeShell}
>   set -e
>   cd ${lib.strings.escapeShellArg ./.}
>   ./update.sh
> '';
> ```
Yeah, using Nix’s script-relative semantics would work for individual packages but not for high-order updaters (e.g. the one used by GNOME packages).

> I feel like this sort of hack really shouldn't be necessary.

Indeed, update scripts and other service info should be as minimal as possible.

> I feel like the ideal behavior here is for the update script to be invoked with the current directory set to the containing directory of the file that set the `passthru.updateScript` attribute (using `builtins.unsafeGetAttrPos`).

Actually, I would expect a bash script to work relative to `PWD` when run manually. But I can see how the knowledge of `PWD` can become blurred when it is invoked by another program.

> However this would likely be a backwards-incompatible change as there probably exist some update scripts that assume the current directory is the root of the repo (even though that's not at all guaranteed as I could run the update script from a subdirectory; I haven't actually confirmed but I assume the current directory is whatever the current directory was when I ran `nix-shell`).

`update-source-version` expects to be called from nixpkgs root so this would break almost every update script. Though I am not against making `common-updater-scrips` work in subdirs and break BC if we specify the expected behaviour and fix all the in-tree `updateScript`s. If we do not want to introduce BC break, we could implement it using `features` from https://github.com/NixOS/nixpkgs/pull/59372.

> I did find at least one script that uses `git rev-parse --show-toplevel` so that script wouldn't be broken by this, but I haven't done an exhaustive survey of update scripts.

Ideally, `update.nix` would work anywhere in the tree but since 99.9% of people will probably call it from the root, I am not sure making the scripts more robust will be worth the effort.

> In any case, this is non-obvious. It might be worth updating the manual to mention the behavioral distinction between providing a path and providing a string.

It is documented in the [manual](https://nixos.org/nix/manual/#ssec-derivation):

> - Every attribute is passed as an environment variable to the builder. Attribute values are translated to environment variables as follows:
>   - Strings and numbers are just passed verbatim.
>   -  A _path_ (e.g., `../foo/sources.tar`) causes the referenced file to be copied to the store; its location in the store is put in the environment variable. The idea is that all sources should reside in the Nix store, since all inputs to a derivation should reside in the Nix store.

I see this issue quite frequently: people miss some detail in Nix manual and then a part of nixpkgs that relies on that knowledge confounds them. Unfortunately, I do not see a solution; the Nix manual is huge and many people did not read it cover to cover (I certainly did not not). And you need to know 90% of Nix manual so we cannot just copy the relevant parts to nixpkgs manual.

----

> Another itch is the way we use nix-shell shebangs in a lot of the updater scripts - the nix-shell invoked there might use another `<nixpkgs>`.

I have `nixPath` set up to point to my nixpkgs checkout and I actually had the opposite problem – some update scripts depended on a package I updated previously so building the `updateScript` was blocked until everything built. Then I was glad that `updateScript`s depended on `NIX_PATH` so I could point it to a cached revision. I agree though, that this behaviour is unintuitive and catering to my minor issue is probably not necessary.

> I guess we should add some documentation/examples about how things should be used, and update the existing scripts to honor these recommendations.

:+1:
