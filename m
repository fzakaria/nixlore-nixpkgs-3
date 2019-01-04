From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Fri, 04 Jan 2019 09:26:32 +0000
Message-ID: <53123.rc245247091@nixpkgs.nixlore.dev>
In-Reply-To: <53123.rc245089758@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.rc245089758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r245247091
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

So, we do need it as `*buildInput`. While it is indeed supposed to be ` nativeBuildInput`, putting it there breaks cross-compilation for me, likely because at the moment something wrong is happening yet it looks alright. I'll keep this issue for another day.
