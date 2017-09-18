From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fcitx-engines.rime: init at 0.3.2
Date: Mon, 18 Sep 2017 05:16:16 +0000
Message-ID: <29460.rc139338158@nixpkgs.nixlore.dev>
In-Reply-To: <29460.patch.d6b8ac6ca855@nixpkgs.nixlore.dev>
References: <29460@nixpkgs.nixlore.dev> <29460.patch.d6b8ac6ca855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29460#discussion_r139338158
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchurl, cmake, boost, glog, leveldb, marisa, opencc,
> +  libyamlcpp, gmock }:
> +
> +stdenv.mkDerivation rec {
> +  name = "librime";
> +  version = "1.2.9";
> +
> +  src = fetchurl {

You can use `fetchFromGitHub` here:

``` nix
{
  src = fetchFromGitHub {
    owner = "rime";
    repo = "librime";
    rev = "rime-${version}";
    sha256 = "...";
  };
}
```
