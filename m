From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httping: add libintl to buildInputs on Darwin
Date: Thu, 11 Oct 2018 13:28:05 +0000
Message-ID: <48188.rc224447286@nixpkgs.nixlore.dev>
In-Reply-To: <48188.patch.acc43c2e495b@nixpkgs.nixlore.dev>
References: <48188@nixpkgs.nixlore.dev> <48188.patch.acc43c2e495b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48188#discussion_r224447286
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/httping/default.nix b/pkgs/tools/networking/httping/default.nix
> @@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.agpl3;
>      maintainers = with maintainers; [ rickynils ];
> -    platforms = platforms.linux;
> +    platforms = [ "x86_64-linux" ] ++ platforms.darwin;

Why restrict the package to x86_64-linux when it seems to work on all linux platforms, i.e. aarch64?

https://hydra.nixos.org/job/nixos/unstable-aarch64/nixpkgs.httping.aarch64-linux
