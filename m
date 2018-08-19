From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: recent `_module.args.pkgs` errors over missing `system.slice`
Date: Sun, 19 Aug 2018 07:58:12 +0000
Message-ID: <45308.c414110800@nixpkgs.nixlore.dev>
In-Reply-To: <45308@nixpkgs.nixlore.dev>
References: <45308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45308#issuecomment-414110800
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tycho01 It seems like the `nixpkgs` version you're using doesn't contain 0ccab4946d5d0405ebced50a7b7f847730d502a9 (that was the commit that removed `system.slice` from `upstreamSystemUnits`) and you've pinned `_module.args.pkgs` to another version that does (i.e. `system.slice` is still expected but you're already using `systemd 238` or later.

I'm not sure if it's a good idea to pin `_module.args.pkgs` to a different version in general (could cause other problems like this one).
