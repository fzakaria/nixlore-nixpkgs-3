From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Abort Qt builds that do not use a supported deriver
Date: Tue, 08 Oct 2019 15:08:51 +0000
Message-ID: <70691.c539559336@nixpkgs.nixlore.dev>
In-Reply-To: <70691@nixpkgs.nixlore.dev>
References: <70691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70691#issuecomment-539559336
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I wasn't looking carefully at the build output for `kcc` and it's actually pyqt that fails because it doesn't use `mkDerivationWith`. I'll anticipate things like
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/graphics/zbar/default.nix#L39

also failing to build, but they're improper fixes anyway.
