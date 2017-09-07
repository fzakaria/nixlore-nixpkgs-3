From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scitools: init at 0.9.0
Date: Thu, 07 Sep 2017 01:31:39 +0000
Message-ID: <29059.rc137429323@nixpkgs.nixlore.dev>
In-Reply-To: <29059.patch.36cf99b6a8bb@nixpkgs.nixlore.dev>
References: <29059@nixpkgs.nixlore.dev> <29059.patch.36cf99b6a8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29059#discussion_r137429323
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scitools/default.nix b/pkgs/development/python-modules/scitools/default.nix
> @@ -0,0 +1,20 @@
> +{lib, fetchurl, python, buildPythonPackage, numpy, matplotlib}:
> +
> +buildPythonPackage rec {
> +  pname = "scitools";
> +  version = "0.9.0";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {

This can be 'simplified' by using `fetchFromGitHub` instead:

``` nix
{
  src = fetchFromGitHub {
    owner = "hplgit";
    repo = "scitools";
    rev = "${name}";
    sha256 = "...";
  };
}
```

Just run `nix-prefetch-url --unpack 'https://github.com/hplgit/scitools/archive/scitools-0.9.0.tar.gz'` to get the sha256 (if it's different).
