From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd service mysteriously starting after NixOS 19.03 -> 19.09 update
Date: Wed, 06 Nov 2019 07:06:34 +0000
Message-ID: <72416.c550176068@nixpkgs.nixlore.dev>
In-Reply-To: <72416@nixpkgs.nixlore.dev>
References: <72416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72416#issuecomment-550176068
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexeymuranov After executing your command I have a NixOS generation with working wifi. Cool, another clue! :) Interestingly, although `nixos-option networking.dhcpcd.enable` still says that dhcpcd is enabled by default, I don't see a running dhcpcd process or a dhcpcd unit in `systemctl list-units`.

@lheckemann `nixos-option networking.dhcpcd.enable` says dhcpcd is set to true, because that is its default. If I explicitly disable dhcpcd, my internet connection works fine, too.

Hmm... I'm confused. I can get wifi to work with `dhcpcd.enable = false;`, but I still don't understand *why* this is not a problem on my other machine.
