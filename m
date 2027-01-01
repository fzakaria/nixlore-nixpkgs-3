From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inkcut: disable pythonMetadataCheckHook
Date: Fri, 01 Jan 2027 20:21:36 +0000
Message-ID: <609423.rc5118711754@nixpkgs.nixlore.dev>
In-Reply-To: <609423.rc5111644296@nixpkgs.nixlore.dev>
References: <609423@nixpkgs.nixlore.dev> <609423.rc5111644296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609423#discussion_r5118711754
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
> @@ -56,6 +56,10 @@ python3.pkgs.buildPythonApplication rec {
>      "inkcut.preview"
>    ];
>  
> +  # Until https://github.com/inkcut/inkcut/issues/461
> +  # is resolved (likely next post-2.1.8 release)
> +  dontCheckPythonMetadata = true;

In that case use `substituteInPlace` to patch `inkcut/__init__.py`.
