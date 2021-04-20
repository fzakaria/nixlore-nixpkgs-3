From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Tue, 20 Apr 2021 15:23:35 +0000
Message-ID: <82131.rc616790237@nixpkgs.nixlore.dev>
In-Reply-To: <82131.rc616556886@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.rc616556886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r616790237
X-GitHub-Login: Ericson2314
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

At this point we don't yet have a CPP for the right stage, so we awkwardly use the previous stage's. That is actually how it worked before because it was using `buildPackages.netbsd.headers`
