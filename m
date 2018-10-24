From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package modem-manager-gui
Date: Wed, 24 Oct 2018 12:22:32 +0000
Message-ID: <48959.rc227763504@nixpkgs.nixlore.dev>
In-Reply-To: <48959.patch.6d34e36ed7a9@nixpkgs.nixlore.dev>
References: <48959@nixpkgs.nixlore.dev> <48959.patch.6d34e36ed7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48959#discussion_r227763504
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    python3
> +    perldevelPackages.Po4a
> +    itstool
> +    libappindicator-gtk3
> +  ];
> +
> +  preConfigure = ''
> +    sed -i 's|! test -e "/usr/include/gdbm/gdbm.h"|false|' configure

Could you create a patch file instead? `sed` calls get outdated pretty fast without any warning.
