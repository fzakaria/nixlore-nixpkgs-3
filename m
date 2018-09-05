From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: Added flag for cddaSupport to play Audio CDs
Date: Wed, 05 Sep 2018 15:23:11 +0000
Message-ID: <46035.c418771850@nixpkgs.nixlore.dev>
In-Reply-To: <46035@nixpkgs.nixlore.dev>
References: <46035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46035#issuecomment-418771850
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked that 7cdb44e7936e9bd45a719085c8edaf138bc681db changes nothing except ordering and whitespace via `git diff-lines 7cdb44e7936e9bd45a719085c8edaf138bc681db~1 7cdb44e7936e9bd45a719085c8edaf138bc681db`

git-diff-lines:

```shell
#!/bin/sh
# Shows diff between + and - sides of git-diff. I.e. shows diff between
# lines that were changed and ignores lines that were moved.

trap 'rm -f "$tmp" "$minustmp" "$plustmp"' 0
tmp=`mktemp git-diff-lines.XXXXXXXX.clock`
minustmp=`mktemp git-diff-lines.XXXXXXXX.minus`
plustmp=`mktemp git-diff-lines.XXXXXXXX.plus`

git diff "$@" | grep -E '^[+-]' > "$tmp"
grep -E '^[-]' "$tmp" | sed 's/^[+-] *//' | sort > "$minustmp"
grep -E '^[+]' "$tmp" | sed 's/^[+-] *//' | sort > "$plustmp"
diff -Nua "$minustmp" "$plustmp" | grep -E '^[-+]'
```

Everything LGTM.
