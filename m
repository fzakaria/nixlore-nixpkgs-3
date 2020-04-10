From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.fmt:_0.8.5_=E2=86=92_0.8.6?=
Date: Fri, 10 Apr 2020 16:28:04 +0000
Message-ID: <84883.rc406834454@nixpkgs.nixlore.dev>
In-Reply-To: <84883.patch.32e50391008f@nixpkgs.nixlore.dev>
References: <84883@nixpkgs.nixlore.dev> <84883.patch.32e50391008f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84883#discussion_r406834454
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fmt/default.nix b/pkgs/development/ocaml-modules/fmt/default.nix
> @@ -1,16 +1,20 @@
> [...]
> +
> +if !stdenv.lib.versionAtLeast ocaml.version "4.03"
> +then throw "fmt is not available for OCaml ${ocaml.version}"
> +else
>  
>  stdenv.mkDerivation {
> -  name = "ocaml${ocaml.version}-fmt-0.8.5";
> +  name = "ocaml${ocaml.version}-fmt-0.8.6";

```suggestion
  pname = "ocaml${ocaml.version}-fmt";
  version = "0.8.6";
```
