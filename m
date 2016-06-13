From: "rdesfo" <rdesfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Steam
Date: Mon, 13 Jun 2016 18:34:13 +0000
Message-ID: <13237.c225668981@nixpkgs.nixlore.dev>
In-Reply-To: <13237@nixpkgs.nixlore.dev>
References: <13237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13237#issuecomment-225668981
X-GitHub-Login: rdesfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to add a steam controller section to the steam wiki page?  I was able to get the controller to work with nixos by adding the following lines to **/etc/nixos/configuration.nix**

``` nix
  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTRS{idVendor}=="28de", MODE="0666"
    KERNEL=="uinput", MODE="0660", GROUP="users", OPTIONS+="static_node=uinput"
  '';
```
