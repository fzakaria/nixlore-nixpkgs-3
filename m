From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 14 May 2020 16:11:35 +0000
Message-ID: <86376.rc425258436@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.d6162dab509a@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.d6162dab509a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r425258436
X-GitHub-Login: emilazy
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

Just more formatting nitpicks, don't mind me...

This should probably look more like:

```
  overrideModAttrs = _: {
    postBuild = ''
      cp -r --reflink=auto ${usb}/libusb vendor/github.com/karalabe/usb
      cp -r --reflink=auto ${usb}/hidapi vendor/github.com/karalabe/usb
    '';
  };
```

(Applies to various files.)

Other indentation issues I noticed: https://github.com/NixOS/nixpkgs/pull/86376/files#diff-f1d73f2dfe1089118177778bd6b8e2b5, https://github.com/NixOS/nixpkgs/pull/86376/files#diff-d6d18e3aa6d1cc223b1b69d1d394dfa3, https://github.com/NixOS/nixpkgs/pull/86376/files#diff-775b8f1049046bc48a248e44668e74eb.
