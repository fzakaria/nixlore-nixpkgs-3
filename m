From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blint: 4.0.1 -> 4.2.2
Date: Tue, 29 Dec 2026 14:33:15 +0000
Message-ID: <608839.rc5087016559@nixpkgs.nixlore.dev>
In-Reply-To: <608839.patch.cd2b1faa559a@nixpkgs.nixlore.dev>
References: <608839@nixpkgs.nixlore.dev> <608839.patch.cd2b1faa559a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608839#discussion_r5087016559
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229143315.CVo1mQp_6B7ChnFQxXeQEy9PCVLzwK59OSLMr8PeN-8@z>

> diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
> @@ -48,26 +60,61 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    # attribution, determinism) using arbitrary host binaries; `/usr/lib/libgmalloc.dylib`
> +    # was just picked by upstream as an on-disk dylib outside the dyld shared
> +    # cache. Substitute Nixpkgs equivalents so they run in the Darwin sandbox.
> +    substituteInPlace tests/test_binary.py \
> +      --replace-fail '"/bin/ls"' '"${lib.getExe' coreutils "ls"}"' \
> +      --replace-fail '"/usr/lib/libgmalloc.dylib"' '"${lib.getLib curl}/lib/libcurl.dylib"' \
> +      --replace-fail '"/usr/bin/curl"' '"${lib.getExe curl}"' \
> +      --replace-fail '"/usr/bin/git"' '"${lib.getExe curl}"'

We can just add `tests/test_binary.py` to the next substitution and remove this line.

```suggestion
```
