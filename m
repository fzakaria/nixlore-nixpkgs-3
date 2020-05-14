From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 14 May 2020 23:58:49 +0000
Message-ID: <86376.rc425493253@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc425258436@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc425258436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r425493253
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/go-ethereum.nix b/pkgs/applications/blockchains/go-ethereum.nix
> @@ -11,7 +11,21 @@ buildGoModule rec {
> [...]
> +  vendorSha256 = "12aw8b8ci7nssidh1yz8d2hk43csdacq5jca9y70rjakpl3zndsz";
> +
> +  overrideModAttrs = (_: {
> +      postBuild = ''
> +      cp -r --reflink=auto ${usb}/libusb vendor/github.com/karalabe/usb
> +      cp -r --reflink=auto ${usb}/hidapi vendor/github.com/karalabe/usb
> +      '';
> +    });

Why not just send a pr?
