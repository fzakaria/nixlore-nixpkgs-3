From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot coerce a set to a string at nixos/modules/system/boot/systemd-lib.nix:65:8
Date: Wed, 15 Mar 2017 14:30:57 +0000
Message-ID: <23921.c286759279@nixpkgs.nixlore.dev>
In-Reply-To: <23921@nixpkgs.nixlore.dev>
References: <23921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23921#issuecomment-286759279
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing this is because `serviceConfig` isn't a submodule in the current systemd module, which prevents us from using module-like machinery like `mkForce` in it (as well as not giving us merge behavior and other niceties). Would be nice to convert it into a submodule...
