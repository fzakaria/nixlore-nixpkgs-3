From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run can't run pennywise
Date: Tue, 10 Sep 2019 11:12:05 +0000
Message-ID: <68267.c529887438@nixpkgs.nixlore.dev>
In-Reply-To: <68267@nixpkgs.nixlore.dev>
References: <68267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68267#issuecomment-529887438
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [exclude list](https://github.com/AppImage/pkg2appimage/blob/master/excludelist) doesn't mention any `libat*` libraries, but as there seem to be multiple AppImages requiring it, we already have `at-spi2-atk` in the list, and it doesn't increase closure size by much, please go ahead and add it. :)

In the meantime, use this overlay until the addition reaches your system:

```nix
self: super: {
  appimage-run = super.appimage-run.override {
    extraPkgs = p: with p; [
      at-spi2-core
    ];
  };
}
```
