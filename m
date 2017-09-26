From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] several MINC additions/updates in separate commits: libminc, minc-tools, minc-widgets, N3, inormalize, EBTKS, mni_autoreg, and some Perl modules
Date: Tue, 26 Sep 2017 05:42:56 +0000
Message-ID: <29782.rc140961590@nixpkgs.nixlore.dev>
In-Reply-To: <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev> <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782#discussion_r140961590
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/inormalize/default.nix b/pkgs/applications/science/biology/inormalize/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, cmake, makeWrapper,
> +  perl, GetoptTabular, MNI-Perllib,
> +  libminc, EBTKS }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "inormalize";
> +  name  = "${pname}-1.0.20";

This version number doesn't correspond to the git revision. For the `79cea9c` revision, a date version should be used: `"${pname}-2014-10-21"`. Or if you want to use this version:

``` nix
{
  pname   = "inormalize";
  version = "1.0.20";
  name    = "${pname}-${version}";
  
  src = fetchFromGitHub {
    # ...
    rev = "release-${version}";
    # ...
  };
}
```
