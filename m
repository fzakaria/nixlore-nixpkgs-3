From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Mon, 27 Aug 2018 07:47:23 +0000
Message-ID: <45644.rc212892068@nixpkgs.nixlore.dev>
In-Reply-To: <45644.rc212891052@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.rc212891052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r212892068
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_shutil_which/default.nix b/pkgs/development/python-modules/backports_shutil_which/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "3.5.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16sa3adkf71862cb9pk747pw80a2f1v5m915ijb4fgj309xrlhyx";
> +  };
> +
> +  # Tests fail: "ValueError: underlying buffer has been detached"

I tried to build and the test phase raised that error. I tried to fix it but it has probably something to do with the test environment in nix. Not sure though.
