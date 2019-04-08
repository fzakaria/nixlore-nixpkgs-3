From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] salt: 2018.3 -> 2019.2, pepper: 0.5.5 -> 0.7.5
Date: Mon, 08 Apr 2019 03:35:41 +0000
Message-ID: <58657.rc272876855@nixpkgs.nixlore.dev>
In-Reply-To: <58657.patch.5f202278555a@nixpkgs.nixlore.dev>
References: <58657@nixpkgs.nixlore.dev> <58657.patch.5f202278555a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58657#discussion_r272876855
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/pepper/default.nix b/pkgs/tools/admin/salt/pepper/default.nix
> @@ -1,17 +1,20 @@
> [...]
> -  name = "salt-pepper-${version}";
> -  version = "0.5.5";
> -  src = fetchurl {
> -    url = "https://github.com/saltstack/pepper/releases/download/${version}/${name}.tar.gz";
> -    sha256 = "1wj1k64ly6af6qsmiizlx32jxh23a37smd9wb57l5zl0x8sfqq1n";
> +  pname = "salt-pepper";
> +  version = "0.7.5";
> +  src = python2Packages.fetchPypi {

I imagine this supports Python 3 since Salt does too - can we swap this to `pythonPackages`?
