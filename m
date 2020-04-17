From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove configurable Java support in browsers, or comment that it does not work?
Date: Fri, 17 Apr 2020 01:01:36 +0000
Message-ID: <84909.c614975787@nixpkgs.nixlore.dev>
In-Reply-To: <84909@nixpkgs.nixlore.dev>
References: <84909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84909#issuecomment-614975787
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note, that even if this gonna to be removed, it is still possible to launch Firefox+IcedTea from prebuilt binaries with following overlay entry:
```
  firefofx-esr-icedtea = with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/0a70d65fd471e30fc1f300cc4eebaf18b56d90b8.tar.gz) {
    config = {
      firefox = {
        icedtea = true;
      };
    };
  });
    wrapFirefox firefoxPackages.firefox-esr-52 { };
```
I'm active user of this because of banking software (sigh).

I also _think_ it's possible to build this from current nixpkgs with:
```
  ff_java = (import <nixpkgs> {
    config = {
      permittedInsecurePackages = [
        "firefox-52.9.0esr"
        "firefox-esr-unwrapped-52.9.0esr"
      ];
      firefox = {
        icedtea = true;
      };
    };
  }).firefox-esr-52;
```
however I never tried to rebuild ff from source.
