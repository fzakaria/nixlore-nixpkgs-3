From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux VFIO modules
Date: Thu, 31 Jan 2019 18:59:31 +0000
Message-ID: <55007.c459464133@nixpkgs.nixlore.dev>
In-Reply-To: <55007@nixpkgs.nixlore.dev>
References: <55007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55007#issuecomment-459464133
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`boot.kernelPatches` mysteriously works now, sorry for wasting anybody who read this dumb issue's time.

```nix
{
  kernelPatches = lib.singleton {
    name = "enable-vfio";
    patch = null;

    extraConfig = ''
      VFIO y
      VFIO_PCI y
    '';
  };
}
```
