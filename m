From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Sun, 04 Nov 2018 13:22:58 +0000
Message-ID: <49721.rc230588570@nixpkgs.nixlore.dev>
In-Reply-To: <49721.rc230578199@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev> <49721.rc230578199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#discussion_r230588570
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/4.nix b/pkgs/development/python-modules/ipykernel/4.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "4.10.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "699103c8e64886e3ec7053f2a6aa83bb90426063526f63a818732ff385202bad";
> +  };
> +
> +  buildInputs = [ nose ] ++ lib.optional isPy27 mock;

Fixed.
