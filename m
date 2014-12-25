From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ardour reports wrong version number
Date: Thu, 25 Dec 2014 15:10:53 +0000
Message-ID: <5468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5468
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @cillianderoiste,

Even though we build from git tag 3.5.403, `ardour --version` reports
3.5-380-g2f6065b.

This is because we're building from a git tree, but without the .git/ directory, so our (manually cached) version info that is built into ardour has gotten out of sync.

Unfortunately the two version numbers have different format, so either we have to maintain two version numbers, or let ardour figure this out on its own by using a full/deep git clone and leaveDotGit.

Do you have any opinion on this?

I have a WIP commit to fix this here:

https://github.com/bjornfor/nixpkgs/commit/e267751dd145056ac012779e4032ba6fade1e46f

This issue is also why I created https://github.com/NixOS/nixpkgs/pull/5252, because there is currently no way to tell fetchgit to do a deep clone.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5468
