From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Make it overridable using `callPackage`
Date: Mon, 12 Aug 2019 03:05:26 +0000
Message-ID: <66503.rc312771329@nixpkgs.nixlore.dev>
In-Reply-To: <66503.patch.cd6033ba97d5@nixpkgs.nixlore.dev>
References: <66503@nixpkgs.nixlore.dev> <66503.patch.cd6033ba97d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66503#discussion_r312771329
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -273,7 +273,7 @@ in
>    fetchhg = callPackage ../build-support/fetchhg { };
>  
>    # `fetchurl' downloads a file from the network.
> -  fetchurl = import ../build-support/fetchurl {
> +  fetchurl = callPackage ../build-support/fetchurl {

We don't need the full `callPackage` infrastructure (the automatic finding of args), so we can just make this overridable instead.

```suggestion
  fetchurl = makeOverridable (import ../build-support/fetchurl) {
```
