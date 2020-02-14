From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Fri, 14 Feb 2020 17:58:51 +0000
Message-ID: <79941.rc379567200@nixpkgs.nixlore.dev>
In-Reply-To: <79941.rc379290965@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev> <79941.rc379290965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#discussion_r379567200
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -142,8 +138,6 @@ let
>              "$out/share/fish/functions/prompt_pwd.fish"
>        sed -i "s|nroff |${groff}/bin/nroff |"               \
>              "$out/share/fish/functions/__fish_print_help.fish"
> -      sed -i "s|/sbin /usr/sbin||" \
> -            "$out/share/fish/functions/__fish_complete_subcommand_root.fish"

The commit that originally introduced that behavior was https://github.com/NixOS/nixpkgs/commit/5cffa00443e222c6c56c346de96734b08f2fa060,
which seems to have been working around hardcoded binaries. Nowadays, it appears
that these places use `command` to test the existence of the binary before
executing (though I didn't check every file). I did two things to test whether
or not this find-replace of binaries is still necessary (not foolproof, but
satisfied my curiosity):

* spun up a NixOS VM and overlayed `fish` to have an empty `postInstall`
* ran `fish` inside of `nix-shell --pure` with an empty `postInstall` and a
temporary `HOME` (`nix-shell -p fish --pure` and then `sh -c 'env HOME=$(mktemp
-d) fish'`

and noticed that in neither scenario did I observe `fish` complain about
anything. I ran the following commands from the root of nixpkgs without any
issue:

* `type _`
* `_ asdf`
* `ls`
* `ls | grep pkgs`

We would probably still want the `etcConfigAppendixText` and `fishPreInitHooks`
to be written out in `postInstall`, but everything else appears unnecessary.

I could remove all of the dead `sed` calls and add whatever new ones are
necessary, or I could wipe out `postInstall` except for `etcConfigAppendixText`
and `fishPreInitHooks`.

cc @ocharles -- as the maintainer, what would you prefer?

EDIT: I would also like to hear thoughts from anybody who has them, not just the maintainer, in order to have a more informed opinion.
