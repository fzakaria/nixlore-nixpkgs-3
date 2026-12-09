From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] liblo: 0.35 -> 0.36
Date: Wed, 09 Dec 2026 17:05:04 +0000
Message-ID: <599679.rc4860460971@nixpkgs.nixlore.dev>
In-Reply-To: <599679.rc4859968954@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev> <599679.rc4859968954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679#discussion_r4860460971
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209170504.C0lKcvv251T0_8LydGjKCcJEz28liNsfUY0Ab8tFkCY@z>

> diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
> @@ -1,31 +1,40 @@
> [...]
> -    maintainers = [ ];
> -    platforms = with lib.platforms; linux ++ darwin;
> +    description = "Lightweight library for Open Sound Control (OSC)";
> +    homepage = "https://liblo.sourceforge.net/";
> +    changelog = "https://github.com/radarsat1/liblo/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ iamanaws ];
> +    platforms = with lib.platforms; unix ++ windows;

> liblo is portable to most UNIX systems (including OS X) and Windows.

I actually built/cross-built for linux, freebsd, netbsd, openbsd and windows (and ran nixpkgs-review for darwin to make sure it keeps working)
