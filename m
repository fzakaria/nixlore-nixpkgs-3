From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyfin-mpv-shim: support darwin
Date: Sun, 27 Dec 2026 05:50:00 +0000
Message-ID: <604033.rc5064748490@nixpkgs.nixlore.dev>
In-Reply-To: <604033.patch.62d2ecf3cb2f@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev> <604033.patch.62d2ecf3cb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#discussion_r5064748490
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227055000.ZTX-7qQ1_lfLqUUMCAYFW1zjT9n86tM4RTFPV7_OcNY@z>

> diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
> @@ -104,6 +122,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
>        jojosch
>      ];
>      mainProgram = "jellyfin-mpv-shim";
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = with lib.platforms; darwin ++ linux;
```
