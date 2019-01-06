From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Direct firmware load for dvb-usb-terratec-htc-stick-drxk.fw failed with error -2
Date: Sun, 06 Jan 2019 15:39:31 +0000
Message-ID: <51215.c451751022@nixpkgs.nixlore.dev>
In-Reply-To: <51215@nixpkgs.nixlore.dev>
References: <51215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51215#issuecomment-451751022
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following to the configuration solved the issue:
```
hardware.firmware = [pkgs.openelec-dvb-firmware];
```
