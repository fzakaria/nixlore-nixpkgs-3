From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03]: python38Packages.uvloop: enable build
Date: Sat, 04 Apr 2020 16:31:02 +0000
Message-ID: <84224.c609054004@nixpkgs.nixlore.dev>
In-Reply-To: <84224@nixpkgs.nixlore.dev>
References: <84224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84224#issuecomment-609054004
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thoughts on if I should amend this PR (e.g. add `postPatch="export SRC_DIR=$(pwd)"` then in preCheck `cp -r $SRC_DIR/tests $TMP_DIR`)?

all you need is:
```
  cp -r $sourceRoot/tests $TMP_DIR
```
assuming that $TMP_DIR is right, you may need to copy it to $out.
