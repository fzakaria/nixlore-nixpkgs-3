From: "sashkachan" <sashkachan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Developing golang in nix. Advise needed
Date: Fri, 04 Mar 2016 10:13:25 +0000
Message-ID: <13670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13670
X-GitHub-Login: sashkachan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have gone through this guide: http://lethalman.blogspot.nl/2015/02/developing-in-golang-with-nix-package.html
Things mostly make sense, but I have no clue how to test my code. Especially, if I have subpackages. nix-build throws "src not set", so should I resort to running "go build" to run my app?
Second, if I define subPackages with my "innerpkg", running nix-build throws "can't load package: package github.com/myuser/project/innerpkg in any of: (lists GOPATH entries)"
I can build my project only with go build if I don't have any subpackages. If I don't have subpackages and I override phases with ' phases = [ "buildPhase" "installPhase"];' nix starts the build, but fails with the following:

```
building /nix/store/zn676by0m8f7z4js1cq4appx2j87gyqc-stdenv/setup: line 877: > pushd: go/src: No such file or directory
```

Can anyone suggest workflow? Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13670
