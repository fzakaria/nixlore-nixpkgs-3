From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Proposal/fetchpypi generalized fetching from pypi
Date: Wed, 01 Feb 2017 21:03:34 +0000
Message-ID: <22257.rc98994136@nixpkgs.nixlore.dev>
In-Reply-To: <22257.rc98357134@nixpkgs.nixlore.dev>
References: <22257@nixpkgs.nixlore.dev> <22257.rc98357134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22257#discussion_r98994136
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -37,6 +37,20 @@ let
>  
>    graphiteVersion = "0.9.15";
>  
> +  fetchPypiMirror = ({ name ? null , pname ? null, version ? null, kind, ext, sha256}:
> +    let
> +      _name = if name == null then "${pname}-${version}" else name;

I think he means
```
fetchPypiMirror = ({kind, ext, sha256, ...} @ args:
  let
    _name = args.name or "${pname}-${version}";
```
