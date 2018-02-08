From: "qfjp" <qfjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Bluetooth
Date: Thu, 08 Feb 2018 18:05:57 +0000
Message-ID: <13289.c364198034@nixpkgs.nixlore.dev>
In-Reply-To: <13289@nixpkgs.nixlore.dev>
References: <13289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13289#issuecomment-364198034
X-GitHub-Login: qfjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@socksy I know it's been a year, but I think it can be fixed by adding this to `/etc/nixos/configuration.nix`:

    hardware.bluetooth.extraConfig = ''
      [general]
      Enable=Source,Sink,Media,Socket
    ''
