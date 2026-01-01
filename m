From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Thu, 01 Jan 2026 18:18:57 +0000
Message-ID: <475318.rc2656533353@nixpkgs.nixlore.dev>
In-Reply-To: <475318.patch.a15169c113e9@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev> <475318.patch.a15169c113e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#discussion_r2656533353
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260101181857.Wpc-IIL_1rdIBdOcXiPdFmBhzxySVd_vr6NN2Ojm-yY@z>

> diff --git a/pkgs/by-name/wa/waterfox-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-unwrapped/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    broken = stdenv.buildPlatform.is32bit;
> +    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
> +    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
> +    changelog = "https://github.com/BrowserWorks/waterfox/releases/tag/${version}";
> +    description = "A privacy-focused Firefox Fork";
> +    homepage = "https://www.waterfox.com";
> +    license = lib.licenses.mpl20;
> +    mainProgram = pname;

```suggestion
    mainProgram = "waterfox";
```
not sure what convention is in buildMozillaMach but hardcoding is preferred to using pname in other parts of nixpkgs
