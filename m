From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Tue, 07 Apr 2015 20:24:16 +0000
Message-ID: <6952.c90720622@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-90720622
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ct-ng wrapper ends up with hardcoded check against "/tmp/nix-build-crosstool-ng-1.20.0.drv-0". That doesn't look right.

I wonder if the wrapper can be simplified, and the "source $stdenv/setup" line be removed, by simply setting PKG_CONFIG_PATH=$PKG_CONFIG_PATH. $PKG_CONFIG_PATH would be expanded at package build time, so all build inputs would be available for pkg-config and ct-ng at runtime. You'll need to add pkgconfig as buildInput of course.

I'm actually surprised that this worked without pkgconfig...! "make menuconfig" requires pkg-config to find headers/libs, unless you have stuff installed in /usr/{lib,include}.
