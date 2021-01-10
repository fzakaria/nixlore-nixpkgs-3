From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sun, 10 Jan 2021 18:45:14 +0000
Message-ID: <79370.c757523818@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-757523818
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a device tree overlay (hifiberry-dacplus.dtbo from `raspberrypifw`) that is not compatible with `fdtoverlay`, but however it is compatible with `dtmerge` from `libraspberrypi`.

`ftdoverlay` exits with `FDT_ERR_NOTFOUND`.

I created my own device tree file and copied it to the `/boot/nixos/` directory and it worked.

On the `nixos-20.09` channel it is possible to say `base = ./.;` and `name = ./my.dtb`. Is there an equivalent configuration in the new `deviceTree` module?
