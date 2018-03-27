From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab fails to start after 2682ba6 "update rubygems version" on 17.09
Date: Tue, 27 Mar 2018 15:29:15 +0000
Message-ID: <36306.c376568356@nixpkgs.nixlore.dev>
In-Reply-To: <36306@nixpkgs.nixlore.dev>
References: <36306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36306#issuecomment-376568356
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. I checked out the matching branch of `nixpkgs`, did a `git revert d09e425` and pointed `nix` to a local checkout of `nixpkgs` by setting `nix.nixPath = [ "nixpkgs=<path>"  ];` in `configuration.nix`. I update with `git pull --rebase` to reapply my revert on top of current `nixpkgs` release branch.
