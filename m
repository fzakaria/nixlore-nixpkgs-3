From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Sat, 23 Jul 2016 14:15:57 +0000
Message-ID: <8160.c234720461@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-234720461
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still a problem. It's a minor problem but still annoying. In fact, it is two problems:
1. You can make an invalid Nix config and it won't be detected. Major usability problem.
2. Your nix store settings are ignored for your build. Sort of minor.

For 1, there needs to be a lint mode on nix. @edolstra would that be hard?

For 2, the workaround is to first build and use the nix config. Maybe nixos-rebuild could have a --nix-only switch? @vcunat would that be hard do you think?
