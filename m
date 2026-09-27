From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 13:57:51 +0000
Message-ID: <565378.rc4115607348@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115607348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927135751.yNCxGbX7e3s0ZbDGK_g2nY9w_HNtJX2twF_dppWNULo@z>

> diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    "$out/bin/ds4" --help >/dev/null
> +    runHook postInstallCheck
> +  '';
> +
> +  # Keep the package current automatically: upstream has no releases, so the
> +  # r-ryantm update bot bumps the pin to the latest `main` commit on every run.

```suggestion
  #  upstream does not releases
```
