From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Fri, 18 Jun 2021 19:36:25 +0000
Message-ID: <62832.c864237076@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-864237076
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a module that includes the nixpkgs used to build the system in the system's closure, links it to `/run/nixpkgs`, and sets NIX_PATH to `nixpkgs=/run/nixpkgs`: https://github.com/mayflower/nixexprs/blob/8d3cc13295a310cb7af7762723b806d3e6bdace4/modules/copy-nixpkgs.nix

+ Advantage: Provides the _exact_ nixpkgs used to build the system
+ Advantage: Uses ambient nixpkgs while allowing overriding using -I
+ Advantage: Provides a consistent nixpkgs for use outside building the system (i.e. `nix-shell -p` will use the same nixpkgs)
+ Advantage: No downloads required
+ Advantage: Does not require multiple rebuilds or rebooting/relogging for environment changes to take effect, after initial setup
+ Disadvantage: uses more space, especially if rebuilding frequently with small changes (this is also very relevant if deploying to remote hosts via the internet with slow upload rates)
+ Disadvantage: does not include git metadata
+ Disadvantage: clobbers NIX_PATH
+ Disadvantage: no declarative pin written to a file
