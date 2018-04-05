From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 17:21:51 +0000
Message-ID: <38468.rc179538957@nixpkgs.nixlore.dev>
In-Reply-To: <38468.patch.e120915248d2@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev> <38468.patch.e120915248d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#discussion_r179538957
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/mesos/default.nix b/pkgs/applications/networking/cluster/mesos/default.nix
> @@ -46,11 +47,13 @@ in stdenv.mkDerivation rec {
>      autoreconfHook
>    ];
>    buildInputs = [
> -    makeWrapper curl sasl jdk
> +    makeWrapper curl sasl
>      python wrapPython boto setuptools leveldb

Looks like leveldb doesn't have a correct install_name.

```
$ ./result/bin/mesos --help
dyld: Library not loaded: /private/tmp/nix-build-leveldb-1.18.drv-0/source/libleveldb.dylib.1
  Referenced from: /src/nixpkgs/./result/bin/mesos
  Reason: image not found
```
