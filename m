From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sun, 08 Dec 2019 00:03:11 +0000
Message-ID: <75138.rc355150866@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r355150866
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ]; # TODO: https://github.com/NixOS/nixpkgs/issues/36468
> +
> +  patches = [
> +    (fetchpatch { # details see https://github.com/linuxmint/xapps/pull/65
> +      url = "https://github.com/linuxmint/xapps/pull/65.diff";
> +      sha256 = "1imcf6nfa1ky0nkirfim3fa7bx72w3k5a5p66bigcm14n0lqli7w";
> +    })
> +  ];

use commit, not pull diffs:

```
hash mismatch in fixed-output derivation '/nix/store/l8nj3dvm41z1j82lsil3h39l51vhmszj-65.diff':
  wanted: sha256:1imcf6nfa1ky0nkirfim3fa7bx72w3k5a5p66bigcm14n0lqli7w
  got:    sha256:0sffclamvjas8ad57kxrg0vrgrd95xsk0xdl53dc3yivpxkfxrnk
cannot build derivation '/nix/store/j9w40qcxr63af1292m52cyz6j453whpz-xapps-1.6.4.drv': 1 dependencies couldn't be built
```
