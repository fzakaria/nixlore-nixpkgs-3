From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Wed, 25 Nov 2015 16:07:34 +0000
Message-ID: <11254.c159656367@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-159656367
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong The package needs to be upgraded to Qt 5.5; [the manual](http://nixos.org/nixpkgs/manual/#sec-language-qt) describes how Qt packaging has changed. If your package requires `extra-cmake-modules`, you should add it to [`kf5PackagesFun`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L6792) if it provides a library or use `kf5_stable.callPackage` instead of `callPackage` if it is simply an application; this will ensure that the package expression is provided a consistent set of dependencies.
