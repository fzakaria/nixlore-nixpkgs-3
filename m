From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Wed, 22 Aug 2018 22:06:45 +0000
Message-ID: <45340.rc212125765@nixpkgs.nixlore.dev>
In-Reply-To: <45340.rc212010258@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev> <45340.rc212010258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#discussion_r212125765
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
> @@ -9,6 +9,9 @@ echo Patching the bootstrap tools...
>  if test -f $out/lib/ld.so.?; then
>     # MIPS case
>     LD_BINARY=$out/lib/ld.so.?
> +elif test -f $out/lib/ld64.so.?; then
> +   # ppc64(le)
> +   LD_BINARY=$out/lib/ld64.so.?

It certainly works without any additional changes, so I guess not …
