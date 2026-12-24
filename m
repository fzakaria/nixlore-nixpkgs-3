From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cisco-packet-tracer_9: 9.0.1 -> 9.2.0
Date: Thu, 24 Dec 2026 12:41:37 +0000
Message-ID: <606515.rc5046301723@nixpkgs.nixlore.dev>
In-Reply-To: <606515.patch.dfcdaafd0098@nixpkgs.nixlore.dev>
References: <606515@nixpkgs.nixlore.dev> <606515.patch.dfcdaafd0098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606515#discussion_r5046301723
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224124137.EsjrI91YiAIHYce9KdI0jjmTkcpc5-DLAtj5nA1kUfM@z>

> diff --git a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
> @@ -20,9 +20,9 @@ appimageTools.wrapType2 (finalAttrs: {
> [...]
>          sources = {
> -          "9.0.1" = {
> -            name = "CiscoPacketTracer_901_Ubuntu_64bit.deb";
> -            hash = "sha256-NoPdh+d5iFNyrpo1wabllNEvST5knnxpdAhynBRZR5s=";
> +          "9.2.0" = {
> +            name = "CiscoPacketTracer_920_Ubuntu_64bit.deb";
> +            hash = "sha256-vAr2GLLZC164n7FGFi70WE8IvsdP1j7V6nCouh+dkB0=";
>            };

We could keep the older versions, so people who wouldn't like to download the new .deb file can still use the old one with `cisco-packet-tracer_9.override { version = "9.0.1"; }`.
At least this was in the older packet tracer releases made by the previous maintainer, so I thought we could do the same for v9 too (but most other packages don't do this):
```suggestion
          "9.0.1" = {
            name = "CiscoPacketTracer_901_Ubuntu_64bit.deb";
            hash = "sha256-NoPdh+d5iFNyrpo1wabllNEvST5knnxpdAhynBRZR5s=";
          };
          "9.2.0" = {
            name = "CiscoPacketTracer_920_Ubuntu_64bit.deb";
            hash = "sha256-vAr2GLLZC164n7FGFi70WE8IvsdP1j7V6nCouh+dkB0=";
          };
```
