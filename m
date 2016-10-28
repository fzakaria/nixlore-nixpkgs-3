From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Fri, 28 Oct 2016 21:21:25 +0000
Message-ID: <16286.rc85612437@nixpkgs.nixlore.dev>
In-Reply-To: <16286.rc82954113@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev> <16286.rc82954113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#discussion_r85612437
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/20.nix b/pkgs/tools/security/gnupg/20.nix
> @@ -3,13 +3,13 @@
>  
>  # Each of the dependencies below are optional.
>  # Gnupg can be built without them at the cost of reduced functionality.
> -, pinentry ? null, x11Support ? true
> +, pinentry ? null, guiSupport ? true

@kirelagin 
By the way I've discovered that pinentry the only way to interactively enter gpg key passphrases. It's not only providing gui but also tui (simple terminal, ncurses), so `guiSupport` is not so accurate either. So I would revert https://github.com/NixOS/nixpkgs/commit/6b9bb7231958340d21ed15c3b5e730710a3b9d14 as it provides no advantage over `gnupg.override { pinentry = null; }` interface.

[offtopic]Nice meeting you here. The world is small :)[/offtopic]
