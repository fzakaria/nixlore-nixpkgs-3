From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Thu, 31 Oct 2019 17:20:20 +0000
Message-ID: <72353.rc341267517@nixpkgs.nixlore.dev>
In-Reply-To: <72353.rc340990913@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev> <72353.rc340990913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#discussion_r341267517
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stytra/default.nix b/pkgs/development/python-modules/stytra/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  colorspacious = callPackage ./colorspacious.nix {};
> +  qimage2ndarray = callPackage ./qimage2ndarray.nix {};
> +  flammkuchen = callPackage ./flammkuchen.nix {};
> +  lightparam = callPackage ./lightparam.nix {};
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    format = "wheel";

@FRidh's [post](https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-522314445) made me think that building wheel is preferred?
