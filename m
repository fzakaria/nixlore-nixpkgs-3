From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion after updating to 17.03
Date: Mon, 03 Apr 2017 13:48:26 +0000
Message-ID: <24170.c291148002@nixpkgs.nixlore.dev>
In-Reply-To: <24170@nixpkgs.nixlore.dev>
References: <24170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24170#issuecomment-291148002
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should really be fixed, because I think most NixOS configurations on ARM machines contain the line above, so when people upgrade to NixOS 17.03 they will run into this problem (and may not be able to figure out what's going on).

In the meantime, in case other people run into this issue, a workaround is to change the following line:
```
platform = pkgs.platforms.raspberrypi2;
```
... into:
```
platform = (import <nixpkgs/pkgs/top-level/platforms.nix>).raspberrypi2;
```
