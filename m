From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3lock-color: fix manpage-name and manpage
Date: Mon, 07 May 2018 20:49:54 +0000
Message-ID: <40095.rc186545688@nixpkgs.nixlore.dev>
In-Reply-To: <40095.patch.04ba6821ceb7@nixpkgs.nixlore.dev>
References: <40095@nixpkgs.nixlore.dev> <40095.patch.04ba6821ceb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40095#discussion_r186545688
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
> @@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
>    installFlags = "PREFIX=\${out} SYSCONFDIR=\${out}/etc MANDIR=\${out}/share/man";
>    postInstall = ''
>      mv $out/bin/i3lock $out/bin/i3lock-color
> +    mv $out/etc/pam.d/i3lock $out/etc/pam.d/i3lock-color

Please remove this line as it will cause problems with PAM authentication. The app starts PAM under the service name 'i3lock', so  the file must be named `/etc/pam.d/i3lock`.
