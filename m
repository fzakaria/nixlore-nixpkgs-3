From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tayga: init at 0.9.2
Date: Fri, 15 Mar 2019 04:12:27 +0000
Message-ID: <57048.rc265844995@nixpkgs.nixlore.dev>
In-Reply-To: <57048.patch.2c330e1382d5@nixpkgs.nixlore.dev>
References: <57048@nixpkgs.nixlore.dev> <57048.patch.2c330e1382d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57048#discussion_r265844995
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tayga/default.nix b/pkgs/tools/networking/tayga/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, autoconf, automake }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.9.2";
> +  name = "tayga-${version}";
> +
> +  src = fetchurl {
> +    url= "http://www.litech.org/tayga/tayga-${version}.tar.bz2";

```suggestion
    url= "http://www.litech.org/${pname}/${pname}-${version}.tar.bz2";
```
