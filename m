From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Proposal/fetchpypi generalized fetching from pypi
Date: Sun, 29 Jan 2017 16:52:06 +0000
Message-ID: <22257.rc98357134@nixpkgs.nixlore.dev>
In-Reply-To: <22257.patch.df6185bf7aa8@nixpkgs.nixlore.dev>
References: <22257@nixpkgs.nixlore.dev> <22257.patch.df6185bf7aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22257#discussion_r98357134
X-GitHub-Login: LnL7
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

you can do this with the default values of the attributeset
