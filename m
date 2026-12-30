From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seamly2d: 2025.8.4.217 -> 2026.12.28.131
Date: Wed, 30 Dec 2026 17:43:49 +0000
Message-ID: <609432.rc5101158637@nixpkgs.nixlore.dev>
In-Reply-To: <609432.patch.e54d1cd8a35a@nixpkgs.nixlore.dev>
References: <609432@nixpkgs.nixlore.dev> <609432.patch.e54d1cd8a35a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609432#discussion_r5101158637
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230174349.-aoVaP15bSZ9av2EPwaNaViVht87KU2ggfxdJ8NcmgU@z>

> diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
> @@ -67,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-r"
>      "CONFIG+=noDebugSymbols"
>      "CONFIG+=no_ccache"
> +    "QT_TOOL.lrelease.binary=${qt6Packages.qttools}/bin/lrelease"

```suggestion
    "QT_TOOL.lrelease.binary=${lib.getExe' qt6Packages.qttools "lrelease"}"
```
