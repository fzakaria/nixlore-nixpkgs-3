From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] substitute: enable strictDeps, structuredAttrs, clean up
Date: Sun, 27 Dec 2026 22:03:09 +0000
Message-ID: <593818.rc5068704347@nixpkgs.nixlore.dev>
In-Reply-To: <593818.rc5060510509@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev> <593818.rc5060510509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818#discussion_r5068704347
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
> @@ -71,17 +71,20 @@ in
> [...]
> -              "${systemd}"
> -              "${pkgs.symlinkJoin {
> -                name = "systemd";
> -                paths = [ systemd ];
> -              }}"
> -            ];
> -          };
> +          pkgs.runCommand "50-coredump.conf"

> Why don't we just remove pkgs.subsitutions all together then? 

(I assume you mean `pkgs.substitute`): Eventually I would like that, yes. But I supposed that would start a new deprecation cycle so that would take a while. I'm fine to skip the cleanup / improvement step and move straight to deprecation of the whole thing now that this doesn't rebuild the world anymore though - the scope of the PR has decreased dramatically since its inception.

> Could you also add some motivation why you think this change is important?

I think this function is too similar to `replaceVars`, but inferior in most cases, and too many ways to do the same thing just adds confusion. `substitute` will complain when a substitution is not valid  (but only if used properly, i.e. with `--replace-fail` when appropriate), but `replaceVars` will also complain about missing substitutions (and no longer exposes the implementation details of `substitute` (the bash function) to the end user).

And in the rare cases where `replaceVars` is not a correct replacement (such as in this one remaining call site) I think the `runCommand` variant is as clean a way to go because the user needs to know the correct parameters for `substitute` (the bash function) anyway and the nix wrapper adds very little in terms of convenience. Maybe I should add the use of `runCommand` to my doc update as well?
