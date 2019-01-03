From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Thu, 03 Jan 2019 18:41:16 +0000
Message-ID: <53123.rc245093521@nixpkgs.nixlore.dev>
In-Reply-To: <53123.rc245089758@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.rc245089758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r245093521
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-common.nix b/pkgs/development/interpreters/python/build-python-package-common.nix
> @@ -10,7 +9,7 @@
>  , ... } @ attrs:
>  
>  attrs // {
> -  buildInputs = buildInputs ++ [ bootstrapped-pip ];
> +  buildInputs = buildInputs ++ [ python.pythonForBuild.pkgs.bootstrapped-pip ];

Good catch. I don't think we actually need it as a build input. We call it already from the store path, and Python packages should never call or import from pip. Doesn't mean they won't do it though...
