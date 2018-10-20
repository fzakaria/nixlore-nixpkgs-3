From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 390.87 -> 410.66
Date: Sat, 20 Oct 2018 02:40:46 +0000
Message-ID: <48661.rc226814022@nixpkgs.nixlore.dev>
In-Reply-To: <48661.patch.67e9be799047@nixpkgs.nixlore.dev>
References: <48661@nixpkgs.nixlore.dev> <48661.patch.67e9be799047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48661#discussion_r226814022
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -16,7 +16,19 @@ let
> [...]
> +
> +  stable_410 = generic {
> +    version = "410.66";
> +    sha256_64bit = "05xjzvj0fgmkpz36dbd7hy2vzl6xxiflzx7kml3k7ad9gy2svdlg";
> +    settingsSha256 = "1nsxz1byshgjs3c03lyx6ya36dp0f2vg2l0d9pkh1i6cpzkp53kz";
> +    persistencedSha256 = "0m4wdpb8w4y323d8py105p9hizwmf2ai8frkl7h77sn3ski17zw6";
> +
> +    patches = lib.optional (kernel.meta.branch == "4.19") ./drm_mode_connector.patch;

On 4xx this patch isn't needed anymore.
