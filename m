From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 02:37:59 +0000
Message-ID: <48637.rc248522144@nixpkgs.nixlore.dev>
In-Reply-To: <48637.r193390471@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.r193390471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248522144
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/desktop/elementary-greeter/default.nix b/pkgs/desktops/elementary/desktop/elementary-greeter/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    })
> +    ./01-meson-sbin-bin.patch
> +    ./01-sysconfdir-install.patch
> +  ];
> +
> +  # This constant is baked into the program
> +  # for discovery of the greeter configuration
> +  mesonFlags = [" --sysconfdir=/etc" ];

```suggestion
  mesonFlags = [ "--sysconfdir=/etc" ];
```
