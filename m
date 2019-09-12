From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solaar: permissions error
Date: Thu, 12 Sep 2019 08:27:20 +0000
Message-ID: <52651.c530722174@nixpkgs.nixlore.dev>
In-Reply-To: <52651@nixpkgs.nixlore.dev>
References: <52651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52651#issuecomment-530722174
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could either include 
```
hardware.logitech.enable = true;
hardware.logitech.enableGraphical = true; # for solaar to be included
```
in your `configuration.nix` which sets up solaa, ltunify and udev rules in one go.
Or you just add `logitech-udev-rules` via `services.udev.packages = with pkgs; [ logitech-udev-rules ];`

Hope that helps
