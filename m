From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] changedetection-io: 0.70.4 -> 0.71.5, pyppeteer-ng: 2.0.0rc13 -> 2.0.1
Date: Sat, 02 Jan 2027 03:49:10 +0000
Message-ID: <606669.rc5120489736@nixpkgs.nixlore.dev>
In-Reply-To: <606669.patch.69a947d8c226@nixpkgs.nixlore.dev>
References: <606669@nixpkgs.nixlore.dev> <606669.patch.69a947d8c226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606669#discussion_r5120489736
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102034910.Inelb3T-ObdIY9HMA947RevQOM7_CkU6CCC0OjuKZIM@z>

> diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
> @@ -121,6 +135,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    "test_unknown_tokens_are_found_without_compiling_here"
> +    # Darwin ignores TZDIR, and its own timezone database is not in the sandbox
> +    "TestFormattableTimestampDaylightSaving"
> +  ];
> +
> +  # The daylight saving tests set TZ, which needs a timezone database.
> +  preCheck = ''
> +    export TZDIR=${python3Packages.tzdata}/${python3Packages.python.sitePackages}/tzdata/zoneinfo

```suggestion
    export TZDIR=${tzdata}/share/zoneinfo
```
