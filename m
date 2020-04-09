From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stella: 4.1.1 -> 6.1.1
Date: Thu, 09 Apr 2020 11:18:54 +0000
Message-ID: <84611.rc406134007@nixpkgs.nixlore.dev>
In-Reply-To: <84611.patch.52a2005e7c58@nixpkgs.nixlore.dev>
References: <84611@nixpkgs.nixlore.dev> <84611.patch.52a2005e7c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84611#discussion_r406134007
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/stella/default.nix b/pkgs/misc/emulators/stella/default.nix
> @@ -1,18 +1,22 @@
> [...]
> +    rev = version;
> +    sha256 = "1iwhslrkq887v035j68lhblybww8r792515rp2m5qzmdgnjzsvbb";
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ SDL2 ];
> +  
> +  enableParallelBuild = true;

```suggestion
  enableParallelBuilding = true;
```
https://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes
