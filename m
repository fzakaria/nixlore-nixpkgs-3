From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Thu, 14 Sep 2023 19:14:57 +0000
Message-ID: <8567.c1720003364@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-1720003364
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are trying to create a derivation for https://github.com/PX4/PX4-Autopilot which contains a pretty complicated sub-module setup. `cmake` and shell scripts invoke `git` many times throughout the build. I think in our case the record/replay wrapping option would make the most sense thought it appears to be called from different sub-directories. I'm wondering if an alternative in this case would be to run `cmake` in some sort of `postFetch`, add the cmake cache and newly generated files to `$out` and then remove the `.git/` directory. Then in the build step invoke `make`.
