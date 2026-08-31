From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: enable zstd support
Date: Mon, 31 Aug 2026 13:57:58 +0000
Message-ID: <543183.rc3895110519@nixpkgs.nixlore.dev>
In-Reply-To: <543183.patch.b97274d13827@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev> <543183.patch.b97274d13827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183#discussion_r3895110519
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831135758.4-hh1J7LOwMR5yzK9K4ibzc-5M9_M5NPJNAmgHZ3dnM@z>

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -276,6 +277,7 @@ stdenv.mkDerivation (
>      propagatedBuildInputs = [
>        ncurses
>        zlib
> +      zstd

Actually I'm not sure this needs to be propagated, I just added it since zlib is also in there. Anyone know what's up with that?
