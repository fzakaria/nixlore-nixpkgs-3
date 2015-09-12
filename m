From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: buildRubyGem: Don't use fetchgit with leaveDotGit
Date: Sat, 12 Sep 2015 16:36:14 +0000
Message-ID: <9830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9830
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchgit used with the leaveDotGit option is currently extremely
nondeterministic (issue #8567), so we should get rid of it.
However, Ruby gems currently use leaveDotGit since it's standard
practice to use `git ls-files -z` in gemspecs. So add a fake 'git'
command to the gem builder's path that emulates it.

TODO: this currently breaks bundix, didn't investigate that yet.

Another issue is that seemingly no one bothers to check if calling 'git' fails,
leading to silent incorrect builds. Maybe we should `kill -9` the parent process
instead of doing `exit 1`? :P

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9830
base-commit: 5a3a42d1f75bbaa9579b6e7b6e4bbfdb4a1015ca
