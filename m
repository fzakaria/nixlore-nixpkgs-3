From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pythonPackages.outcome, pythonPackages.trio
Date: Fri, 11 May 2018 16:57:50 +0000
Message-ID: <40191.rc187673029@nixpkgs.nixlore.dev>
In-Reply-To: <40191.patch.f78c25239e9a@nixpkgs.nixlore.dev>
References: <40191@nixpkgs.nixlore.dev> <40191.patch.f78c25239e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40191#discussion_r187673029
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ib1x47knlad9pljb64ywfiv6m3dfrqqjwka6j1b73hixmszb5h4";
> +  };
> +
> +  checkInputs = [ pytest pyopenssl trustme ];

You're sure the last two are only needed for testing?
