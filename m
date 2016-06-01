From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm: 1495 -> 1532
Date: Wed, 01 Jun 2016 10:01:10 +0000
Message-ID: <15882.c222948215@nixpkgs.nixlore.dev>
In-Reply-To: <15882@nixpkgs.nixlore.dev>
References: <15882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15882#issuecomment-222948215
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, on my system (with the master branch of the nixpkgs repository) it builds without problems using the command:

``` shell
$ nix-build --option build-use-chroot true -K -A jwm
```

It also installs without problems with the following in the system configuration:

``` nix
  services.xserver.windowManager.jwm.enable = true;
  nixpkgs.config.packageOverrides = pkgs: rec {
    jwm = pkgs.callPackage /alt/nixpkgs/pkgs/applications/window-managers/jwm {};
  };

```

Could it be some other issue with Travis that is causing this error?
