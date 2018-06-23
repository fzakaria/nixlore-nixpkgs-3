From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: can't detect default hypervisor nor setting one
Date: Sat, 23 Jun 2018 19:57:07 +0000
Message-ID: <42433.c399704054@nixpkgs.nixlore.dev>
In-Reply-To: <42433@nixpkgs.nixlore.dev>
References: <42433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42433#issuecomment-399704054
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the minimal setup you need is:
```
virtualisation.libvirtd.enable = true;
environment.systemPackages = [ pkgs.virtmanager ]; 
```
And then just start `virt-manager`.
