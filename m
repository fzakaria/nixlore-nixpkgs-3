From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: init at 18.01.00
Date: Tue, 13 Feb 2018 23:08:20 +0000
Message-ID: <34877.rc168032395@nixpkgs.nixlore.dev>
In-Reply-To: <34877.patch.f4bea835ae2e@nixpkgs.nixlore.dev>
References: <34877@nixpkgs.nixlore.dev> <34877.patch.f4bea835ae2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34877#discussion_r168032395
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, json_c, flex, bison, dtc, pciutils, dmidecode, iasl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "fwts-${version}";
> +  version = "18.01.00";
> +
> +  src = fetchzip {
> +    url = "http://fwts.ubuntu.com/release/fwts-V18.01.00.tar.gz";

Consider reusing `version` here, to simplify bumps
