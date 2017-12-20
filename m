From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add macOS support for KeePassXC package
Date: Wed, 20 Dec 2017 08:54:45 +0000
Message-ID: <32879.c353003087@nixpkgs.nixlore.dev>
In-Reply-To: <32879@nixpkgs.nixlore.dev>
References: <32879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32879#issuecomment-353003087
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added support for macOS in b693f989f65d55d2213c52b716cf26fe60e40ad0 and proposed a fix for `No known features for CXX compiler "Clang" version 4.0.1.` upstream: https://github.com/keepassxreboot/keepassxc/pull/1308 (already merged). I have opted for the app bundle packaging: the app will show in the launcher if ~/Applications is a link to (or contains links into) ~/.nix-profile/Applications. (It can still be launched from console with `open -a keepassxc`. However, both the dock and the open command have severe cache invalidation issues and it was taking me some effort to convince them that they should stop running old binaries after reinstallations of the application. Nevertheless, the first installation is smooth.)
