From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: rewrite stripHash
Date: Thu, 07 Nov 2019 21:33:42 +0000
Message-ID: <66161.c551274995@nixpkgs.nixlore.dev>
In-Reply-To: <66161@nixpkgs.nixlore.dev>
References: <66161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66161#issuecomment-551274995
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl `stripHash` is effectively a replacement for `basename` sans switches with the additional behavior of stripping the hash if present, except the current behavior doesn't treat all possible arguments as a filename. In particular, if the argument starts with `--`, `stripHash` assumes it's a filename but `basename` treats it as a switch. I realize this is a rather esoteric issue, but it really bugged me.

The core fix here is just

```diff
-    strippedName="$(basename "$1")"
+    strippedName="$(basename -- "$1")"
```

The rest of the changes seek to optimize `stripHash` by getting rid of unnecessary process spawns. The old implementation invokes both `grep` and `cut` to do stuff that `bash` can do entirely in shell script. This optimization makes `stripHash` significantly faster, which will be useful if you're calling this on a lot of filenames. I measured the cost of spawning a subshell alone at being ~70x the cost of direct option manipulation; I didn't even measure how long it takes to run `grep` and `cut` but it must be even more expensive than the mere fork.
