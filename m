From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bumblebee: allow legacy nvidia drivers
Date: Sun, 23 Jun 2019 08:43:41 +0000
Message-ID: <59780.c504732061@nixpkgs.nixlore.dev>
In-Reply-To: <59780@nixpkgs.nixlore.dev>
References: <59780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59780#issuecomment-504732061
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz Huge thanks for the example code. It's a tiny bit off, but it helped me try the legacy drivers

```nix
{
  # ...

  boot.kernelPackages = pkgs.linuxPackages.extend (self: super: {
    nvidia_x11 = super.nvidia_x11_legacy390;
  });

  # ...
}
```
