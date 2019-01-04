From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `git-annex` has a wrong idea about `cp` on darwin
Date: Fri, 04 Jan 2019 22:37:02 +0000
Message-ID: <53423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53423
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During configure, `git-annex`’s configuration script checks for certain features of the `cp` command, to quote the source:

```haskell
	, testCp "cp_a" "-a"
	, testCp "cp_p" "-p"
	, testCp "cp_preserve_timestamps" "--preserve=timestamps"
	, testCp "cp_reflink_auto" "--reflink=auto"
```

The latter two are not available on macOS, but nevertheless get enabled (I suppose `coreutils` is in `PATH` when configuring?).

Things we can do:

1. Wrap `git-annex` with `coreutils` on darwin.
2. I haven’t really looked into how this build system works, but maybe we can pass configure flags to explicitly disable these features no matter what on darwin?
3. Patch it away.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53423
