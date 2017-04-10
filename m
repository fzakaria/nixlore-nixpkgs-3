From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: TPM and debug shell
Date: Mon, 10 Apr 2017 22:56:14 +0000
Message-ID: <24499.rc110781922@nixpkgs.nixlore.dev>
In-Reply-To: <24499.patch.27d5ccd8bdd2@nixpkgs.nixlore.dev>
References: <24499@nixpkgs.nixlore.dev> <24499.patch.27d5ccd8bdd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24499#discussion_r110781922
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
>        "--with-kbd-loadkeys=${kbd}/bin/loadkeys"
>        "--with-kbd-setfont=${kbd}/bin/setfont"
>        "--with-rootprefix=$(out)"
> +      "--with-debug-shell=${bashInteractive}"

Shouldn't this be `${bashInteractive}/bin/bash`?
