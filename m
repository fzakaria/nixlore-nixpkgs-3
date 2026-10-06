From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Tue, 06 Oct 2026 12:21:20 +0000
Message-ID: <567590.rc4195150875@nixpkgs.nixlore.dev>
In-Reply-To: <567590.patch.b8a39d278df9@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.patch.b8a39d278df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4195150875
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006122120.wYeISZ_k1WB_QAOCwfvWutCbxTw9tmR11yvTGNm-keI@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2446,6 +2450,8 @@ with pkgs;
>  
>    marimo = with python3Packages; toPythonApplication marimo;
>  
> +  mcp-atlassian = with python3Packages; toPythonApplication mcp-atlassian;

From upstream document https://mcp-atlassian.soomiles.com/docs, it seems the only expected usecase for this package is as an application. If so, this should resides under `pkgs/by-name/mc` in the first place.
