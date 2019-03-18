From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Mon, 18 Mar 2019 22:21:34 +0000
Message-ID: <57859.rc266665227@nixpkgs.nixlore.dev>
In-Reply-To: <57859.rc266650393@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.rc266650393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266665227
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +  	gappsWrapperArgs+=(--prefix PATH : "${stdenv.lib.makeBinPath [ wmctrl ]}")
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A fast application launcher for Linux, written in Python, using GTK+";

Yay, we are probably full of this
