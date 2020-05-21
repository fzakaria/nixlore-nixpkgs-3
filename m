From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_ocamlPackages.mirage-crypto_0.6.2_=E2=86=92_0.7?= =?utf-8?q?.0_and_updated/new_dependencies?=
Date: Thu, 21 May 2020 05:08:13 +0000
Message-ID: <88467.rc428447036@nixpkgs.nixlore.dev>
In-Reply-To: <88467.patch.b51871b30d2f@nixpkgs.nixlore.dev>
References: <88467@nixpkgs.nixlore.dev> <88467.patch.b51871b30d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88467#discussion_r428447036
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/io-page/unix.nix b/pkgs/development/ocaml-modules/io-page/unix.nix
> @@ -0,0 +1,17 @@
> [...]
> +  inherit (io-page) version src minimumOCamlVersion;
> +
> +  propagatedBuildInputs = [ cstruct io-page ];
> +  checkInputs = [ ounit ];
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    inherit (io-page.meta) homepage;

The `license` field may also be inherited.
