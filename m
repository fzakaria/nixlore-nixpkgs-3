From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Thu, 03 Jan 2019 18:31:16 +0000
Message-ID: <53123.rc245090726@nixpkgs.nixlore.dev>
In-Reply-To: <53123.rc245089758@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.rc245089758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r245090726
X-GitHub-Login: Ericson2314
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

Alternatively, since you use it explicitly below, maybe it doesn't need to be any sort of imput.
