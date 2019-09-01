From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Add system.copySystemConfiguration = true
Date: Sun, 01 Sep 2019 02:21:39 +0000
Message-ID: <67475.c526880064@nixpkgs.nixlore.dev>
In-Reply-To: <67475@nixpkgs.nixlore.dev>
References: <67475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67475#issuecomment-526880064
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of protecting users from themselves. We have rollbacks, people can use version control for their nixos configs. I don't see much benefit in adding this option, and as @grahamc said above, it creates a false sense of security that their configs are backed up when really it's just configuration.nix, which I try to encourage people to keep as minimal as possible (ideally just imports) e.g. https://github.com/disassembler/network/blob/master/machines/irkutsk.nix is the configuration.nix I symlink for my main laptop.
