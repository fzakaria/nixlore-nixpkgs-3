From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3lock-color: fix manpage-name and manpage
Date: Mon, 07 May 2018 15:06:47 +0000
Message-ID: <40095.rc186452361@nixpkgs.nixlore.dev>
In-Reply-To: <40095.patch.04ba6821ceb7@nixpkgs.nixlore.dev>
References: <40095@nixpkgs.nixlore.dev> <40095.patch.04ba6821ceb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40095#discussion_r186452361
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
>    installFlags = "PREFIX=\${out} SYSCONFDIR=\${out}/etc MANDIR=\${out}/share/man";
>    postInstall = ''
>      mv $out/bin/i3lock $out/bin/i3lock-color
> +    mv $out/share/man/man1/i3lock.1 $out/share/man/man1/i3lock-color.1
> +    sed -i 's/^\.B i3lock$/.B i3lock-color/' $out/share/man/man1/i3lock-color.1
>    '';
>    meta = with stdenv.lib; {
>      description = "A simple screen locker like slock";

While you're at it, can you please add a hint here on how this differs from regular `i3lock`, for example
"A simple screen locker like slock, enhanced version with extra color options" 
(feel free to come up with a better wording).
