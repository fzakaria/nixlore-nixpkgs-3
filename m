From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyoxigraph: merge definitions with oxigraph package
Date: Mon, 29 Jun 2026 22:36:25 +0000
Message-ID: <529198.rc3495085515@nixpkgs.nixlore.dev>
In-Reply-To: <529198.patch.f9c508e1bfc9@nixpkgs.nixlore.dev>
References: <529198@nixpkgs.nixlore.dev> <529198.patch.f9c508e1bfc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529198#discussion_r3495085515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260629223625.9RmSxXDtguhSuRihcTkIt7WlYrvBzjXaIgNbw_5Dv_k@z>

> diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
> @@ -1,18 +1,27 @@
> [...]
> -  rustPlatform,
> +  apple-sdk_15,
> +  buildPythonPackage ? null,
> +  enablePython ? false,
>    fetchFromGitHub,
>    installShellFiles,
> +  pkg-config,
> +  pythonPackages ? null,

```suggestion
  python3Packages,
```
