From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-udev-rules: use proper path for udev/rules.d
Date: Wed, 15 Nov 2017 17:06:29 +0000
Message-ID: <31705.c344660035@nixpkgs.nixlore.dev>
In-Reply-To: <31705@nixpkgs.nixlore.dev>
References: <31705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31705#issuecomment-344660035
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add `pkgs.android-udev-rules` to `services.udev.packages`. Or better, use `programs.adb.enable`, which does it for you.

https://github.com/NixOS/nixpkgs/blob/a165a383a2745e11a3a50536adf2c6e79633b6d1/nixos/modules/programs/adb.nix#L24-L28
