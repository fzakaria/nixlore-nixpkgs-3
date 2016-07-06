From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: don't use shell wrapper for env binary, this breaks shebangs
Date: Wed, 06 Jul 2016 16:39:22 +0000
Message-ID: <16733.c230831147@nixpkgs.nixlore.dev>
In-Reply-To: <16733@nixpkgs.nixlore.dev>
References: <16733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16733#issuecomment-230831147
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~I get a strange failure when using symlinks, looks like that breaks something in the darwin stdenv (the coreutils package works fine) but I'm not sure how to debug this~~~

```
these derivations will be built:
  /nix/store/vzlzp4nkck62rk1is7prlkfli8rax8zx-shell.drv
building path(s) ‘/nix/store/bbx3sqy0nb0yra8xl34xkxqam3gpalwg-shell’
builder for ‘/nix/store/vzlzp4nkck62rk1is7prlkfli8rax8zx-shell.drv’ failed to produce output path ‘/nix/store/bbx3sqy0nb0yra8xl34xkxqam3gpalwg-shell’
error: build of ‘/nix/store/vzlzp4nkck62rk1is7prlkfli8rax8zx-shell.drv’ failed
```

Never mind that, I was using `nix-build -p`
