From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wootility: add darwin support; wootility: 5.4.2 -> 5.4.3; wootility: add debtquity as maintainer
Date: Fri, 04 Dec 2026 21:07:35 +0000
Message-ID: <593907.rc4805976234@nixpkgs.nixlore.dev>
In-Reply-To: <593907.patch.d094e27230c9@nixpkgs.nixlore.dev>
References: <593907@nixpkgs.nixlore.dev> <593907.patch.d094e27230c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593907#discussion_r4805976234
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204210735.H0NFvjhhF2pj08aEOmMj9ZUN5IDpu1ci-5PrWnCd_Sc@z>

> diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
> @@ -1,51 +1,108 @@
> [...]
> +  };
>  
> -  extraInstallCommands = ''
> -    wrapProgram $out/bin/wootility \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +  srcs = {
> +    inherit x86_64-linux;
> +    aarch64-linux = x86_64-linux;

I don't think this would work as-is.
