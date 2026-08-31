From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Mon, 31 Aug 2026 03:34:33 +0000
Message-ID: <555814.rc3891527637@nixpkgs.nixlore.dev>
In-Reply-To: <555814.patch.ebfd79222803@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.patch.ebfd79222803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3891527637
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831033433.CbU4JtlQ_10oVMOF-2xRQluXQYUVgJYi_Mansu5SwXw@z>

> diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  jujutsu,
> +  enableOpencode ? false,
> +  opencode,
> +  enableResourceMonitor ? true,
> +  # Server-only: skips the Electron desktop workspace build entirely.
> +  # `t3code-desktop` builds its own desktop-enabled copy of
> +  # `t3code-unwrapped`.
> +  t3code-unwrapped ? callPackage ./unwrapped.nix { enableDesktop = false; },

the comment is too much, no need to pass the param explicitly, enableDesktop should default to false

```suggestion
  t3code-unwrapped ? callPackage ./unwrapped.nix { },
```
