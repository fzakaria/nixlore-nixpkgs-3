From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Fri, 21 Aug 2015 18:27:49 +0000
Message-ID: <8567.c133523908@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-133523908
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the main reason of having the `leaveDotGit` option around is to be able to answer a few git commands.  The most common is likely to be `git describe`, but I would not bet on the fact that this is the only one.

What I can suggests would be to provide a placeholder `.git` directory in the downloaded sources which serves as a cache of expected commands.  Then we provide a wrapped `git` command which check if this `.git` folder is a repository or a cache and issue an error if there is no cache hit for the given command.

Also, note that Hydra (used to?) relies on `leaveDotGit` to do things such as merging top-git branches.  So we might be able to remove it from the nix expression, but we will have to keep it in the script.
