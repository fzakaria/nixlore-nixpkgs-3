From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 is not working with qt55 applications
Date: Fri, 20 May 2016 13:01:34 +0000
Message-ID: <15569.c220599262@nixpkgs.nixlore.dev>
In-Reply-To: <15569@nixpkgs.nixlore.dev>
References: <15569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15569#issuecomment-220599262
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I see, so there is nothing much that can be done at the moment.

I am still not very sure about how qt/kde packages are working so the following questions might be silly, but  at the moment `fcitx-qt5` is in `kde5PackagesFun` because it depends on `extra-cmake-modules`, so:
- Is it fine to have `fcitx-qt5` in `kde5PackagesFun` and `qt5LibsFun` at the same time?
- I tried to put `fcitx-qt5` in `qt5LibsFun` and build the package with `nix-build -A qt55.fcitx-qt5` but it failed with `called without required argument ‘extra-cmake-modules’`, is something missing?
- After #15498 get fixed, should `kde5.fcitx-qt5` in the [fcitx wrapper](https://github.com/NixOS/nixpkgs/blob/f6eb6862221bff46a143fb10b1c16a5ce1f32027/pkgs/tools/inputmethods/fcitx/wrapper.nix#L18) be replaced by `qt55.fcitx-qt5 qt56.fcitx-qt5`?
