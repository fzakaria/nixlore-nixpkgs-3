From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djvulibre: patching multiple CVEs
Date: Tue, 03 Dec 2019 12:20:49 +0000
Message-ID: <74875.c561143335@nixpkgs.nixlore.dev>
In-Reply-To: <74875@nixpkgs.nixlore.dev>
References: <74875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74875#issuecomment-561143335
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be also some other issues with this. I ran a nix-review build on the 19.09 PR:

```
[16/444/549 built (4 failed), 2913 copied (19276.7/19287.7 MiB), 7082.3 MiB DL] building birdfont-2.27.0 (buildPhase): build/libbirdfont/PenTool.c: In function �cannot build derivation '/nix/store/4jf3qxpwn5qnkf8dwhca2x3mrq5b96zm-env.drv': 4 dependencies couldn't be built
[548 built (4 failed), 2913 copied (19276.7 MiB), 7082.3 MiB DL]
error: build of '/nix/store/4jf3qxpwn5qnkf8dwhca2x3mrq5b96zm-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74876
4 package failed to build:
gscan2pdf k3d octaveHg winswitch
```

k3d, octaveHg and winswitch are unrelated, but gscan2pdf seems to be related.
So I'll briefly look into that.
