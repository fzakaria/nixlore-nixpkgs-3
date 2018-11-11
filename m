From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable musl support for ebtables
Date: Sun, 11 Nov 2018 20:43:35 +0000
Message-ID: <50242.rc232503628@nixpkgs.nixlore.dev>
In-Reply-To: <50242.patch.8a8698608cf0@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev> <50242.patch.8a8698608cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242#discussion_r232503628
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ebtables/default.nix b/pkgs/os-specific/linux/ebtables/default.nix
> @@ -12,16 +23,28 @@ stdenv.mkDerivation rec {
>    makeFlags =
>      [ "LIBDIR=$(out)/lib" "BINDIR=$(out)/sbin" "MANDIR=$(out)/share/man"
>        "ETCDIR=$(out)/etc" "INITDIR=$(TMPDIR)" "SYSCONFIGDIR=$(out)/etc/sysconfig"
> -      "LOCALSTATEDIR=/var"
> +      "LOCALSTATEDIR=/var" "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"

We' have issues with this in the past. Sometimes packages will save $CC in their output for debugging, causing a dependency on the compiler. To avoid that, you should just do ```CC=${stdenv.cc.targetPrefix}cc```.
