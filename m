From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Fri, 08 Mar 2019 17:28:15 +0000
Message-ID: <53852.c471009451@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-471009451
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to fix services similar to hydron? https://github.com/NixOS/nixpkgs/blob/9fa52ae9a22091c978857ef5440372c06da4c99e/nixos/modules/services/web-servers/hydron.nix#L95-L123
It seems that to remove `PermissionsStartOnly = true` we need to replace `ExecStartPre=/nix/store/...-unit-script-hydron-pre-start` by `ExecStartPre=+/nix/store/...-unit-script-hydron-pre-start` (notice the added *+*), how can this be achived?
I'm asking because I have this issue in writing a module for miniflux.
