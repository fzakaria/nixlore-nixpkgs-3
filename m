From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] protobuf: build with cmake instead of autoconf
Date: Wed, 15 Apr 2020 18:46:35 +0000
Message-ID: <84824.rc409058177@nixpkgs.nixlore.dev>
In-Reply-To: <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
References: <84824@nixpkgs.nixlore.dev> <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84824#discussion_r409058177
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -1,60 +1,68 @@
> [...]
> -    platforms = stdenv.lib.platforms.unix;
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.unix;
>      homepage = "https://developers.google.com/protocol-buffers/";
> +    maintainers = [ lib.maintainers.eamsden ];
>    };
>  
> -  passthru.version = version;

👍 
This is not needed anymore, was used before `pname` era:
* https://github.com/NixOS/nixpkgs/blob/f58c96149d18d96061f1b5a1b176bd33325f543a/pkgs/development/libraries/protobuf/generic.nix
* f58c96149d18d96061f1b5a1b176bd33325f543a
