From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 19 Dec 2019 11:35:53 +0000
Message-ID: <61253.rc359816617@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r359816617
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +  version = "2.1.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b3c8c2a62d85c3fa188ecde04b473d38b9fba8e14537b4a88d4a82e61d0a1a2d";
> +  };
> +
> +  resnet50 = fetchzip {

I have a pending MR regarding this: https://github.com/NixOS/nixpkgs/pull/50679

Didn't finish it. But I believe the weights/models files should be coordinated together in Nixpkgs between all the ML packages.
