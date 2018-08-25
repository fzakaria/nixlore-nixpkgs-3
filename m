From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sat, 25 Aug 2018 16:22:57 +0000
Message-ID: <39329.c415980315@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-415980315
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In both cases we need to document this in the release notes. The choice is now:

 1. Accept this breakage
 1. Make conditional on `stateVersion`

As this realistically could break boot, without resort (hey, it's been a week of uptime, I nix-collect-garbage -d already my older boot options), I think gating behind `stateVersion` would be better.

At least the change isn't too invasive, and if one would like to keep `stateVersion < 18.09`, they could realistically apply the same change locally if the predictable naming is desired; `${config.boot.initrd.extraUdevRulesCommands}` even looks like a workable place to put the fix locally.
