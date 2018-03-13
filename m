From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 11:56:04 +0000
Message-ID: <36903.c372640492@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372640492
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the proper fix here would be to have `qmake` depend on version of `glibc` where `popen()` just calls `${pkgs.bash}/bin/sh` instead of `/bin/sh`, right?
