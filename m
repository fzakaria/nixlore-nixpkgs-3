From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Tue, 17 Apr 2018 17:32:39 +0000
Message-ID: <38822.rc182165192@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#discussion_r182165192
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
> @@ -49,12 +49,12 @@ in rec {
>      linux = pkgs.utillinux;
>    };
>    getconf = singleBinary "getconf" {
> -    linux = if hostPlatform.libc == "glibc" then lib.getBin pkgs.glibc
> +    linux = if stdenv.cc.libc == "glibc" then lib.getBin pkgs.glibc

`stdenv.cc.libc` is a derivation :D, you'll want to go back to how it was before.
