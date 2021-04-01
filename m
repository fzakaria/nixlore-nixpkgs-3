From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Thu, 01 Apr 2021 16:39:42 +0000
Message-ID: <82004.rc605797795@nixpkgs.nixlore.dev>
In-Reply-To: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.patch.302773e58051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r605797795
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
> +  ] ++ (lib.optional withNetworkMap graphviz)
> +    ++ (lib.optional withDbus dbus);

```suggestion
  ] ++ lib.optional withNetworkMap graphviz
    ++ lib.optional withDbus dbus;
```
