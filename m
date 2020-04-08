From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dia:_2017-06-22_=E2=86=92_2020-04-07?=
Date: Wed, 08 Apr 2020 14:08:09 +0000
Message-ID: <84555.c610981507@nixpkgs.nixlore.dev>
In-Reply-To: <84555@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555#issuecomment-610981507
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, unfortunately, it is not easy to automate it. At best you will be able to keep `automake` & co. and `preConfigure` from the original expression and use the following hack to disable meson when not available:

```nix
  ${if builtins.pathExists "${src}/meson.build" then null else "dontUseMesonConfigure"} = true;
  ${if builtins.pathExists "${src}/meson.build" then null else "dontUseNinjaBuild"} = true;
  ${if builtins.pathExists "${src}/meson.build" then null else "dontUseNinjaInstall"} = true;
 ```

With 8 steps, it is also feasible, if annoying, to run the bisection manually.
