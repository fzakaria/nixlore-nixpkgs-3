From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba: change options
Date: Sun, 21 Sep 2014 20:25:30 +0000
Message-ID: <3995.c56311427@nixpkgs.nixlore.dev>
In-Reply-To: <3995@nixpkgs.nixlore.dev>
References: <3995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3995#issuecomment-56311427
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point was more to get some-kind of convention that we keep across modules, among the common option names that we have, we have the following:
- cfg.enable (~300)
- cfg.extraConfig (54)
- cfg.configFile (15)
- cfg.configText (5)

I think configText and configFile serve the same purpose.  I do not want to see every module implementing both configFile & configText.

configFile is nicer for migration from a previous system (no need to learn about readText functions).

On the other hand configText is better for modularity, if somebody want to make another module to overwrite the configuration file completely.

So, I think we should land configText as-is, and probably migrate other configFile options to configText as soon as the password story is resolved and that we have an option type to auto-load paths when they are provided as arguments of configText.
