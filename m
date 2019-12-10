From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maestral: 0.4.2 -> 0.6.1
Date: Tue, 10 Dec 2019 05:49:10 +0000
Message-ID: <75417.rc355853589@nixpkgs.nixlore.dev>
In-Reply-To: <75417.patch.0af1d3601449@nixpkgs.nixlore.dev>
References: <75417@nixpkgs.nixlore.dev> <75417.patch.0af1d3601449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75417#discussion_r355853589
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro5/default.nix b/pkgs/development/python-modules/pyro5/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "02i3g35hjrvkiyjaskm2r5zrp3sjgxs8himksb0f6n093vg3lhrl";
> +  };
> +
> +  propagatedBuildInputs = [ serpent ];
> +
> +  disabled = pythonOlder "3.6";

usually disabled follows version in ordering of attrs
