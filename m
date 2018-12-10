From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] railcar: init at 1.0.4
Date: Mon, 10 Dec 2018 19:05:58 +0000
Message-ID: <51838.rc240340501@nixpkgs.nixlore.dev>
In-Reply-To: <51838.patch.e376aecb1ea5@nixpkgs.nixlore.dev>
References: <51838@nixpkgs.nixlore.dev> <51838.patch.e376aecb1ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51838#discussion_r240340501
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/railcar/default.nix b/pkgs/applications/virtualization/railcar/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchFromGitHub, fetchpatch, rustPlatform, libseccomp }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "railcar=${version}";

```suggestion
  name = "railcar-${version}";
```
