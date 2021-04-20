From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Tue, 20 Apr 2021 10:30:05 +0000
Message-ID: <82131.rc616556886@nixpkgs.nixlore.dev>
In-Reply-To: <82131@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r616556886
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -453,39 +447,35 @@ let
> [...]
> -    extraPaths = [ common.src ];
> +    extraPaths = with netbsd; [ common.src ];
>      headersOnly = true;
>      noCC = true;
> -    # meta.platforms = lib.platforms.netbsd;
> -    makeFlags = [ "RPCGEN_CPP=${buildPackages.gcc-unwrapped}/bin/cpp" ];
> +    meta.platforms = lib.platforms.netbsd;
> +    makeFlags = [ "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp" ];

Wouldn't just `stdenv` be sufficient or correcter here? Or do buildPackages.stdenv.cc.cc and stdenv.cc.cc have the same effective hostPlatform they run on?
