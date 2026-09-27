From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:00:39 +0000
Message-ID: <565378.rc4115614838@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115614838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927140039.wJYf0fXYVpUS3OBmMiynVvvwHhjqW2koX_m04mBPTaY@z>

> diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 -t "$out/bin" ds4 ds4-server ds4-bench ds4-eval ds4-agent
> +
> +    # Wrap upstream's GGUF downloader as `ds4-download-model`, patching its
> +    # project-root detection to use $DS4_HOME (default: cwd) instead of the
> +    # read-only store path that `dirname $0` resolves to.

```suggestion
    # Do not default to CWD which is in the nix store
```
