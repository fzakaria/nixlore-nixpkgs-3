From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Wed, 30 Oct 2019 13:47:18 +0000
Message-ID: <72057.rc340622486@nixpkgs.nixlore.dev>
In-Reply-To: <72057.rc339853874@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.rc339853874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r340622486
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    python3Packages.lxml # fixes: man/meson.build:111:0: ERROR: Could not execute command "/build/source/tools/xml_helper.py".
> +  ];
> +
> +  buildInputs =
> +    if enableSystemd then [udev] else [eudev];
> +
> +  preConfigure = ''
> +    patchShebangs .

I have made the shebang patching more specific, and similar to how its done in the `systemd` derivation.
