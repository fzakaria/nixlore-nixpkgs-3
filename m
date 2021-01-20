From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Wed, 20 Jan 2021 15:26:43 +0000
Message-ID: <82004.rc561052254@nixpkgs.nixlore.dev>
In-Reply-To: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.patch.302773e58051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r561052254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    libudev
> +    libusb1
> +    libxml2
> +    ncurses
> +    qemu
> +    sqlite
> +  ] ++ lib.optional withNetworkMap graphviz
> +    ++(lib.optional withDbus dbus;

```suggestion
    ++ (lib.optional withDbus dbus);
```
