From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZooKeeper clustering broken on 19.03 due to /etc/hosts change
Date: Wed, 13 Mar 2019 10:40:41 +0000
Message-ID: <57566.c472369958@nixpkgs.nixlore.dev>
In-Reply-To: <57566@nixpkgs.nixlore.dev>
References: <57566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57566#issuecomment-472369958
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the Debian reference manual (https://www.debian.org/doc/manuals/debian-reference/ch05.en.html#_the_legacy_network_connection_and_configuration):
> For a system with a permanent IP address, that permanent IP address should be used here instead of 127.0.1.1.

The implementation in `modules/config/networking.nix` fails to take this into account as well.
