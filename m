From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:33:29 +0000
Message-ID: <57611.rc268838343@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268838343
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -218,93 +219,119 @@
> [...]
> -    "rounds" of following build-time dependency edges before one reaches a
> -    fixed point where, by the sliding window principle, the platform triple no
> -    longer changes. Indeed, this happens with cross-compilation, where only
> -    rounds of native dependencies starting with the second necessarily coincide
> -    with native packages.
> +    Finally, if the depending package is a compiler or other
> +    machine-code-producing tool, it might need dependencies that run at "emit
> +    time". This is for compilers that (regrettably) insist on being in built

```suggestion
    time". This is for compilers that (regrettably) insist on being built
```
