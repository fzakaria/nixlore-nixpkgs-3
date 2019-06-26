From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee with legacy nvidia driver
Date: Wed, 26 Jun 2019 09:07:47 +0000
Message-ID: <30185.c505789872@nixpkgs.nixlore.dev>
In-Reply-To: <30185@nixpkgs.nixlore.dev>
References: <30185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30185#issuecomment-505789872
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into the same issue and opened #59780 to fix it, but I always get the error reported by @SchrodingerZhu in #56729.

In #59780 @jD91mZM2 suggests setting this option:

```nix
boot.kernelPackages = pkgs.linuxPackages.extend (self: super: {
  nvidia_x11 = super.nvidia_x11_legacy390;
});
```

But that still seems to cause problems and/or use the newest driver in some cases.

I'll try to investigate further
