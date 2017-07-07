From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p qt5.qtbase drops files into my current directory
Date: Fri, 07 Jul 2017 08:10:29 +0000
Message-ID: <27174.c313617085@nixpkgs.nixlore.dev>
In-Reply-To: <27174@nixpkgs.nixlore.dev>
References: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174#issuecomment-313617085
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The files are created by `pkgs/development/libraries/qt-5/qtbase-setup-hook.sh` which is a `setupHook` of `qtbase`. 

I know a `shellHook` can create files outside the store when used with `nix-shell` but I am a bit surprised as well to see this happening by other parts.
