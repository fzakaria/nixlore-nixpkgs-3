From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Thu, 03 May 2018 22:14:51 +0000
Message-ID: <39420.rc185951112@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc185941321@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc185941321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r185951112
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/for-meta.nix b/lib/systems/for-meta.nix
> @@ -19,7 +19,11 @@ in rec {
> [...]
>    freebsd = [ patterns.isFreeBSD ];
>    # Should be better, but MinGW is unclear, and HURD is bit-rotted.
> -  gnu     = [ { kernel = parse.kernels.linux; abi = parse.abis.gnu; } ];
> +  gnu     = [
> +    { kernel = parse.kernels.linux; abi = parse.abis.gnu; }
> +    { kernel = parse.kernels.linux; abi = parse.abis.gnueabi; }
> +    { kernel = parse.kernels.linux; abi = parse.abis.gnueabihf; }
> +  ];

I'm fine either way. I made some changes upstream to GNU Config that are leading me to reconsider some of this stuff a bit. E.g. maybe ABI should be a per-kernel namespace.

 - http://lists.gnu.org/archive/html/config-patches/2018-04/threads.html
 - http://lists.gnu.org/archive/html/config-patches/2018-05/threads.html
