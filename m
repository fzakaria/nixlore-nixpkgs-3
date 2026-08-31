From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Mon, 31 Aug 2026 03:34:54 +0000
Message-ID: <555814.rc3891528802@nixpkgs.nixlore.dev>
In-Reply-To: <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3891528802
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831033454.eRsMXD7o8WbQ3jOP76SQkS-y9Z2UqjyjLD1ftUglx8M@z>

> diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  paths = [ t3code-unwrapped ];
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  # Only the `t3` CLI/headless server is wrapped here. The desktop launcher
> +  # lives in the separate `t3code-desktop` package, which owns the Electron
> +  # dependency.

```suggestion
```
