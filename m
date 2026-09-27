From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 13:59:24 +0000
Message-ID: <565378.rc4115611670@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115611670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927135924.iUJxVmnPVgwkvt6F2jrlflliHKcBnZ9jcNVtNe7ud6U@z>

> diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +      --replace-fail 'ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)' 'ROOT=''${DS4_HOME:-$PWD}' \
> +      --replace-warn './download_model.sh' 'ds4-download-model'
> +    runHook postInstall
> +  '';
> +
> +  # `ds4-download-model` shells out to curl (and optionally the `hf` CLI for the
> +  # huge PRO files); make curl available and point it at a CA bundle if the
> +  # environment doesn't already set one.

```suggestion
```
