From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Mon, 31 Aug 2026 03:31:16 +0000
Message-ID: <555814.rc3891518033@nixpkgs.nixlore.dev>
In-Reply-To: <555814.patch.ebfd79222803@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.patch.ebfd79222803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3891518033
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831033116.JijOQqqhF6fkVgmYiN-mbL73oJfPaUFtbUgovTGsIl4@z>

> diff --git a/pkgs/by-name/t3/t3code-cli/unwrapped.nix b/pkgs/by-name/t3/t3code-cli/unwrapped.nix
> @@ -129,51 +124,41 @@ stdenv.mkDerivation (
>      installPhase = ''
>        runHook preInstall
>  
> -      mkdir --parents "$out"/libexec/t3code/apps/desktop "$out"/libexec/t3code/apps/server
> +      # The server build output is always installed. The desktop workspace
> +      # output is only present with `enableDesktop`; the `t3code-desktop`
> +      # package consumes it from there.

redundant / over-explanatory
```suggestion
```
