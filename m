From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: init at 0.29.0
Date: Tue, 25 Jun 2019 01:23:26 +0000
Message-ID: <63725.c505239793@nixpkgs.nixlore.dev>
In-Reply-To: <63725@nixpkgs.nixlore.dev>
References: <63725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63725#issuecomment-505239793
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break the scry package
```
builder for '/nix/store/lidci1fs0zfb6h8ypykv1q62bfysx175-scry-0.7.1.20180919.drv' failed with exit code 1; last 10 log lines:

  require "./config"
  ^

  in /nix/store/p9zj24ygr8xr633a6xjrlb7k30gxm7ab-crystal-0.29.0/lib/crystal/compiler/crystal/config.cr:37: undefined constant Crystal::Codegen::Target

      @@default_target : Crystal::Codegen::Target?
                         ^~~~~~~~~~~~~~~~~~~~~~~~
cannot build derivation '/nix/store/1p3z9zp6my9r15d2ny5ml165a74nvmyv-env.drv': 1 dependencies couldn't be built
[10 built (1 failed), 38 copied (1233.4 MiB), 213.1 MiB DL]
error: build of '/nix/store/1p3z9zp6my9r15d2ny5ml165a74nvmyv-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/63725
1 package failed to build:
scry
```
