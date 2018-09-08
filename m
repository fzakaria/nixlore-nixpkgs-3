From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: can't detect default hypervisor nor setting one
Date: Sat, 08 Sep 2018 05:34:27 +0000
Message-ID: <42433.c419614845@nixpkgs.nixlore.dev>
In-Reply-To: <42433@nixpkgs.nixlore.dev>
References: <42433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42433#issuecomment-419614845
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome3.dconf` is a system service that needs to be added to `services.dbus.packages` by your desktop environment. If you create your own environment, you will need to add it yourself (adding `programs.dconf.enable = true;` to `configuration.nix` should work). Nix does not contain a mechanism for representing a dependency on a service.
