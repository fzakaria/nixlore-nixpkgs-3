From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pythonparser: init at 1.3
Date: Fri, 18 Jan 2019 10:03:28 +0000
Message-ID: <54231.rc248986484@nixpkgs.nixlore.dev>
In-Reply-To: <54231.patch.16587d45c2c7@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev> <54231.patch.16587d45c2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231#discussion_r248986484
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonparser/default.nix b/pkgs/development/python-modules/pythonparser/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pythonparser";
> +  version = "1.3";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0qby6w2pcfwxi4w62rly08d9wj32amf6m7rmbrqw0xz6mirq7rrp";
> +  };
> +  LC_ALL = "en_US.UTF-8";

Was this because of a unicode issue? Also for this to work you need to add  ` glibcLocales` to `nativeBuildInputs`.
