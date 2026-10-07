From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Wed, 07 Oct 2026 04:57:04 +0000
Message-ID: <567590.rc4203201876@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4195150875@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4195150875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4203201876
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007045704.5_pXdQqHWcHwiI3uYxZguTF83jP6G7OlfvfOWQGbB7A@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2446,6 +2450,8 @@ with pkgs;
>  
>    marimo = with python3Packages; toPythonApplication marimo;
>  
> +  mcp-atlassian = with python3Packages; toPythonApplication mcp-atlassian;

Oh is that so? I might need to update other PRs then.

But does that mean, the `python3Packages.mcp-atlassian` derivations still stay, just this top-level is replaced with an alias under `pkgs/by-name/mc`, or should the Python package entry points be removed entirely, and the derivation moved to `pkgs/by-name/...`? (Also, where do I learn more about such best-practices?)
