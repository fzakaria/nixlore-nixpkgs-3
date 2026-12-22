From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-genai: 2.33.0 -> 3.9.0
Date: Tue, 22 Dec 2026 18:57:22 +0000
Message-ID: <602187.rc5022356862@nixpkgs.nixlore.dev>
In-Reply-To: <602187.patch.634ad2ee70b7@nixpkgs.nixlore.dev>
References: <602187@nixpkgs.nixlore.dev> <602187.patch.634ad2ee70b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602187#discussion_r5022356862
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-genai/default.nix b/pkgs/development/python-modules/google-genai/default.nix
> @@ -61,16 +66,42 @@ buildPythonPackage rec {
> [...]
> +    pytest-asyncio
>      pytestCheckHook
>    ];
>  
> -  # ValueError: GOOGLE_GENAI_REPLAYS_DIRECTORY environment variable is not set
> -  doCheck = false;
> +  # Integration tests require API replays not shipped in the source archive.
> +  pytestFlags = [

Use `enabledTestPaths` instead
