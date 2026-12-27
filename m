From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-mpv-shim: support darwin
Date: Sun, 27 Dec 2026 05:46:07 +0000
Message-ID: <604033.rc5064732848@nixpkgs.nixlore.dev>
In-Reply-To: <604033.patch.191c899a4244@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev> <604033.patch.191c899a4244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#discussion_r5064732848
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227054607.po-fL-gU7NJhrEmO6r0A9xSVyEHbCaDlRVuGF01s4eI@z>

> diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
> @@ -18,30 +19,46 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> 
> +  nativeBuildInputs =
> +    lib.optionals stdenv.hostPlatform.isLinux [
> +      wrapGAppsHook3
> +    ]
> +    ++ [
> +      gobject-introspection
> +    ];

```suggestion
  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    gobject-introspection
    wrapGAppsHook3
  ];
```
`gobject-introspection` only feeds `wrapGAppsHook3`, so these should go in the optional block together.
