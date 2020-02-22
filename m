From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: 1.3.0 -> 1.3.1
Date: Sat, 22 Feb 2020 17:55:03 +0000
Message-ID: <80781.c589981617@nixpkgs.nixlore.dev>
In-Reply-To: <80781@nixpkgs.nixlore.dev>
References: <80781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80781#issuecomment-589981617
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained here: https://github.com/NixOS/nixpkgs/pull/80196#issuecomment-589879298 simply switching from `platforms.linux` to `platforms.unix` plus adding `IOKit` to `buildInputs` for darwin did not fix the issue (the build still fails on `#include <IOKit/IOKitlib.h>`), so I changed https://github.com/NixOS/nixpkgs/pull/80196 to not use libfido2 for darwin.

I have no way to test and debug locally on macos/darwin and debugging via gramacofborg bot is tedious and not very reasonable.
