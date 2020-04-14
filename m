From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service fails to start #2
Date: Tue, 14 Apr 2020 18:54:27 +0000
Message-ID: <74736.c613620526@nixpkgs.nixlore.dev>
In-Reply-To: <74736@nixpkgs.nixlore.dev>
References: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736#issuecomment-613620526
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My case was simple. I own a Legacy NVIDIA card, and at some point, I suppose the default NVIDIA driver is no longer compatible with it. I'm not sure why the error doesn't appear in journalctl when using `-u display-manager`, but looking at all of `journalctl` showed me the driver was incompatible. The solution for me was to add this to configuration.nix:

```
  boot.kernelPackages = pkgs.linuxPackages.extend (self: super: {
    nvidia_x11 = super.nvidia_x11_legacy390;
  });
```

I'll keep this issue open because it seems @aniketd 's error is different from mine, and could be a bug in nixpkgs.
