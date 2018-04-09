From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iaca: init at 3.0, 2.1
Date: Mon, 09 Apr 2018 23:31:47 +0000
Message-ID: <38659.rc180260204@nixpkgs.nixlore.dev>
In-Reply-To: <38659.patch.c9f3e2755381@nixpkgs.nixlore.dev>
References: <38659@nixpkgs.nixlore.dev> <38659.patch.c9f3e2755381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38659#discussion_r180260204
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/iaca/2.1.nix b/pkgs/development/tools/iaca/2.1.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, makeWrapper, requireFile, patchelf, gcc, unzip }:
> +assert stdenv.system == "x86_64-linux";
> +with stdenv.lib;
> +
> +stdenv.mkDerivation {
> +  name = "iaca-2.1";

Why this particular version?
