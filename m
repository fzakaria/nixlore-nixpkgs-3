From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Sat, 17 Oct 2015 14:24:15 +0000
Message-ID: <8567.c148918815@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-148918815
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal: somewhat similar to https://github.com/NixOS/nixpkgs/pull/9830 but take it a step further:

Add an attribute to fetchgit, `gitCommands`, an array of git commandlines, e.g. `[ "ls-files -z" ]`. Before fetchgit removes `.git`, it runs all git commands, saving the output in `.git-commands/${command}`. It also arranges for a fake `git` command be added to the build PATH so that when package builds run `git`, they are intercepted, and the cached output is printed out, or a useful error message is given.

Thoughts? I probably won't be able to implement a prototype any time soon, but may give it a shot.
