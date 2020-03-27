From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bumping gitlab to 12.9.x fails
Date: Fri, 27 Mar 2020 09:25:35 +0000
Message-ID: <83478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83478
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Bumping gitlab to 12.9.x fails in `vgo2nix`:

**To Reproduce**
Steps to reproduce the behavior:
1. `cd pkgs/applications/version-management/gitlab`
2. `./update.py update-all`
3. The script fails with the following error output:

```panic: Error processing import path "dmitri.shuralyov.com/gpu/mtl": unrecognized import path "dmitri.shuralyov.com/gpu/mtl"

goroutine 1 [running]:
main.main()
	/build/go/src/github.com/adisbladis/vgo2nix/main.go:239 +0x6d2
```

I checked out the `gitaly` subdir. `go.sum` contains the following line
```
dmitri.shuralyov.com/gpu/mtl v0.0.0-20190408044501-666a987793e9/go.mod h1:H6x//7gZCb22OMCxBHrMx7a5I7Hp++hsVxbQ4BYO7hU=
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83478
