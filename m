From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rubyLibs are now broken
Date: Sat, 21 Feb 2015 03:28:38 +0000
Message-ID: <6340.c75353489@nixpkgs.nixlore.dev>
In-Reply-To: <6340@nixpkgs.nixlore.dev>
References: <6340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6340#issuecomment-75353489
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the old ruby/generated.nix <https://github.com/NixOS/nixpkgs/blob/65c7c61841652e070ca4f0209df142aa7c69ea73/pkgs/development/interpreters/ruby/generated.nix> file that contains a list of packages that were removed along with rubyLibs.

I have no idea how many of those have been moved to the new bundlerEnv system, but if the answer isn't "most" then I don't see how rubyLibs has been "phased out". It might be good to have rubyLibs alongside the new system for as long as packages are being *phased in*.

I was (read: still am) using at least two of those packages daily: tmuxinator and Jekyll. So far I've been surviving with a branch of the commit before they were removed (git branch rubyLibs ea5594679c438a4666f29a209f68b6cce81054f5), but it would be nice to have them back in my configuration.nix. I'm in the process of making a bundlerEnv derivation for tmuxinator based on the instructions on the mailing list, but I haven't quite figured it out yet.

Sorry, I don't want to make too much of a stink about this (I still have my rubyLibs branch), but something probably needs to happen before this hits NixOS stable and trips up even more people.
