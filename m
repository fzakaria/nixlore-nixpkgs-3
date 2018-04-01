From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hangups: 0.4.4
Date: Sun, 01 Apr 2018 06:06:48 +0000
Message-ID: <38255.rc178449087@nixpkgs.nixlore.dev>
In-Reply-To: <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev> <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255#discussion_r178449087
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readlike/default.nix b/pkgs/development/python-modules/readlike/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "readlike";
> +  version = "0.1.2";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ck65ycw51f4xnbh4sg9axgbl81q3azpzvd5f2nvrv2fla9m8r08";
> +  };
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
