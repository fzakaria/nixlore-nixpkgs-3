From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Thu, 01 Nov 2018 14:57:35 +0000
Message-ID: <49534.c435067300@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-435067300
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that udev rules file does not rename the network interfaces anymore. As doesn't any other of the shipped rules with systemd.

It looks like this functionality was moved into networkd through https://github.com/NixOS/systemd/blob/nixos-v239/network/99-default.link. Not sure if we want to enable networkd by default just for predictable interface names. I've just tested it and it would work fine with our scripted networking though.
