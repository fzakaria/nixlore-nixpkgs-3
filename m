From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 11:16:47 +0000
Message-ID: <50835.c440237736@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440237736
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildGoPackage still needs a fix to not put all binaries into a subdirectory:

```
$ nix build -f . pkgsCross.aarch64-multiplatform.elvish
$ ls -la ./result-bin/bin/linux_arm64
.r-xr-xr-x 9.8M root  1 Jan  1970 elvish
```
