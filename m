From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: add geographiclib and update geopy
Date: Tue, 11 Dec 2018 16:02:10 +0000
Message-ID: <51839.rc240673307@nixpkgs.nixlore.dev>
In-Reply-To: <51839.rc240643317@nixpkgs.nixlore.dev>
References: <51839@nixpkgs.nixlore.dev> <51839.rc240643317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51839#discussion_r240673307
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geographiclib/default.nix b/pkgs/development/python-modules/geographiclib/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  disabled = false;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "635da648fce80a57b81b28875d103dacf7deb12a3f5f7387ba7d39c51e096533";
> +  };
> +
> +  doCheck = false;  # too much

This was copy-pasted from geopy package. It probably shouldn't belong in this newly created file.
