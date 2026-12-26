From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: enable Wayland support by default on Linux
Date: Sat, 26 Dec 2026 21:39:36 +0000
Message-ID: <607695.rc5062933680@nixpkgs.nixlore.dev>
In-Reply-To: <607695.patch.747de2e25e68@nixpkgs.nixlore.dev>
References: <607695@nixpkgs.nixlore.dev> <607695.patch.747de2e25e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607695#discussion_r5062933680
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226213936.zRGzMClY76mIuXgs7TtWD7VeJG8aN63EdcMZ8Xl1ltM@z>

> diff --git a/pkgs/by-name/pa/pass/package.nix b/pkgs/by-name/pa/pass/package.nix
> @@ -26,7 +26,7 @@
>    dmenu ? null,
>    x11Support ? !stdenv.hostPlatform.isDarwin,
>    dmenuSupport ? (x11Support || waylandSupport),
> -  waylandSupport ? false,
> +  waylandSupport ? stdenv.hostPlatform.isLinux,

Use `lib.meta.availableOn stdenv.hostPlatform wl-clipboard`
