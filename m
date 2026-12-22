From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t3code: bake T3 Connect public identifiers into the web client
Date: Tue, 22 Dec 2026 05:26:36 +0000
Message-ID: <555921.rc5012141091@nixpkgs.nixlore.dev>
In-Reply-To: <555921.patch.e7c5c78d244a@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev> <555921.patch.e7c5c78d244a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921#discussion_r5012141091
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222052636.e7EZB9idnlCXwDehsq9G9hpsWA1jRFx-sgLb8SzXpJE@z>

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -96,6 +98,15 @@ let
> [...]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "--prefix"
> +      "PATH"
> +      ":"
> +      (lib.makeBinPath [
> +        desktop-file-utils
> +        xdg-utils
> +      ])

`desktop-file-utils` seems unnecessary since we use shared Electron and upstream skips `update-desktop-database` when `!environment.isPackaged`

```suggestion
      (lib.makeBinPath [
        xdg-utils
      ])
```
