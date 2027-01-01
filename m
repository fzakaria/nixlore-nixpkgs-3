From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ha-mcp: 9.1.0 -> 10.0.0
Date: Fri, 01 Jan 2027 08:20:16 +0000
Message-ID: <608916.rc5115551980@nixpkgs.nixlore.dev>
In-Reply-To: <608916.patch.d0aa4253d5fe@nixpkgs.nixlore.dev>
References: <608916@nixpkgs.nixlore.dev> <608916.patch.d0aa4253d5fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608916#discussion_r5115551980
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101082016.WWVyd_7Hn4GQd3_b3yfllSuaAN26rEu1rn9FrS3FRwg@z>

> diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
> @@ -54,24 +53,26 @@
> [...]
> -    hash = "sha256-IlJ/wCXITsg0yl9fugeJBozZJ2jTPymWlkRfgqaNeOM=";
> +    hash = "sha256-fer1gMJKpwUCrM1aCdRZ6JOB8H5ekdoPqQeKbH/V4qQ=";
>    };
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail "uv_build>=0.12.17,<0.14" "uv_build"
> +      --replace-fail "uv_build==0.13.8" "uv_build"

use `pythonRelaxBuildSystem`
