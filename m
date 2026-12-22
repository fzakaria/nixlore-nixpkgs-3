From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.33.0 -> 3.36.0
Date: Tue, 22 Dec 2026 19:11:56 +0000
Message-ID: <598869.rc5022537950@nixpkgs.nixlore.dev>
In-Reply-To: <598869.rc5022454684@nixpkgs.nixlore.dev>
References: <598869@nixpkgs.nixlore.dev> <598869.rc5022454684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598869#discussion_r5022537950
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -206,10 +206,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    "tests/stage/test_stage_telemetry.py"
>  
>      # Upstream release tooling
>      "tests/packaging"
>      "tests/test_assemble_channel.py"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Darwin's file system is case-sensitive which, ironically, breaks this test

Thanks for the reminder, Fixed
