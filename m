From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 22 Dec 2026 17:14:58 +0000
Message-ID: <531657.rc5021029001@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r5021029001
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222171458.N-TIo7UFwBUjOZHdPcg4fSLxWoWLx5kcNCrX_wReeAY@z>

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -501,6 +478,136 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
> [...]
> +  src = {
> +    #...
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs # in case scripts are run outside of a pnpm call
> +    pnpmCacheConfigHook
> +    pnpm # At least required by pnpmConfigHook, if not other (custom) phases

```suggestion
    pnpm # At least required by pnpmCacheConfigHook, if not other (custom) phases
```
