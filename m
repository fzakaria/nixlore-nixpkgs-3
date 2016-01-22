From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.7.5 -> 0.8.6
Date: Fri, 22 Jan 2016 13:24:16 +0000
Message-ID: <12533.c173920726@nixpkgs.nixlore.dev>
In-Reply-To: <12533@nixpkgs.nixlore.dev>
References: <12533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12533#issuecomment-173920726
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're making a good point. I don't even trust Hashicorp. Not because they are bad developers but because the go community doesn't have any releases or tooling to actively track security issues. The fallback is to read all the new commits on all of the 54 dependencies of this project which is not something really reasonable to do.

As a packager, ideally I would be able to depend on a fixed set of package akin to Haskell's LTS, and only diverge when necessary (eg: depend on an unreleased feature, bugfix, ...). And have the tooling to support that with a way to consolidate the diversions in future LTS releases.

Right now because each Go developer has it's own GOPATH with a different set of checked-out revisions we are going to run into more conflicts that with Haskell where (probably) most developers test their package against a set of LTS releases (and get feedback from the LTS guys when compilation fails). Also because most packages aren't released with versioning, developers tend to break APIs without thinking too much about it. Also because of the missing versioning the best guess to select a commit is to take any commit that's younger than the parent project.

Sorry of being negative, I'm still feeling the pain of taking 2 hours to update this dependency set. Once I'll have recovered I will have another go at it and here is what I propose:
Use as much of the go-packages.nix as possible and keep the rest in the project. Would that be alright ?
