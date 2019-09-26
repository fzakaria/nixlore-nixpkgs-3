From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: force malloc(0) realloc(0) to be valid
Date: Thu, 26 Sep 2019 16:55:21 +0000
Message-ID: <58056.c535593122@nixpkgs.nixlore.dev>
In-Reply-To: <58056@nixpkgs.nixlore.dev>
References: <58056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58056#issuecomment-535593122
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when I add those flags to stdenv some new things fail to compile `zlib` because it doesn't recognize those flags anymore:
```
builder for '/nix/store/sgjvsi1hlgkx6s51bm2nlsnh2an70690-zlib-1.2.11-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1; last 10 log lines:
  patching sources
  updateAutotoolsGnuConfigScriptsPhase
  configuring
  configure flags: --prefix=/nix/store/wr1j82qbys4khig6gzm8zm3l3cyhpngb-zlib-1.2.11-armv7l-unknown-linux-gnueabihf --shared ac_cv_func_malloc_0_nonnull=yes ac_cv_func_realloc_0_nonnull=yes
  Using armv7l-unknown-linux-gnueabihf-ar
  Using armv7l-unknown-linux-gnueabihf-ranlib
  Using armv7l-unknown-linux-gnueabihf-nm
  unknown option: ac_cv_func_malloc_0_nonnull=yes
  ./configure --help for help
  ** ./configure aborting.
cannot build derivation '/nix/store/rfy7a17f9vps4l281y8id8902pakyadp-python-2.7.16-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
```

relevant commit: https://github.com/illegalprime/nixpkgs/commit/4e79d1dcd57ad7d0603b6727fb22efc77dd18944

maybe autotools has a way to set default flags even if they might not exist (cc @Mic92)
