From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm: add support for darwin
Date: Mon, 23 Jul 2018 12:58:06 +0000
Message-ID: <43993.rc204390356@nixpkgs.nixlore.dev>
In-Reply-To: <43993.patch.8b306bab12b1@nixpkgs.nixlore.dev>
References: <43993@nixpkgs.nixlore.dev> <43993.patch.8b306bab12b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43993#discussion_r204390356
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cntlm/default.nix b/pkgs/tools/networking/cntlm/default.nix
> @@ -21,11 +26,17 @@ stdenv.mkDerivation rec {
> [...]
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ stdenv.lib.platforms.darwin;
>    };
> +} // stdenv.lib.optionalAttrs stdenv.isDarwin {
> +  CXX = "clang++";
> +  CC = "clang";
> +  CPP = "clang -E";
> +  CXXCPP = "clang++ -E";

Should `CXX`/`CC` not be set by default? If `CPP = "cpp"; CXXCPP = "cpp";` also works the platform condition could be removed.
cc @LnL7
