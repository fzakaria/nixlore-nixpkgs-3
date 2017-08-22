From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module gitlab-runner: introduce configOptions and configFile
Date: Tue, 22 Aug 2017 20:01:10 +0000
Message-ID: <28293.c324135523@nixpkgs.nixlore.dev>
In-Reply-To: <28293@nixpkgs.nixlore.dev>
References: <28293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28293#issuecomment-324135523
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu I just don't see the big advantage of having the Nix expression translated to TOML automatically. I mean there is no additional support from Nix, you still have to look up all the config options in the gitlab runner documentation and you can produce and invalid configuration. In addition you also have do do a mental translation from TOML to Nix in order to configure it.

But regarding your second comment that's a good hint 😄.
I can just do 
```configFile = pkgs.writeText "conf.toml" ''my config''```
which is quick way to fix the incompatibility. Might be worth to add this to the changelog.
