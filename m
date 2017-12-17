From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Sun, 17 Dec 2017 19:05:17 +0000
Message-ID: <32730.c352277485@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-352277485
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For icons to be loaded `/etc/per-user-pkgs/tobias/share` would have to be added to `XDG_DATA_DIRS` variable. Though the `$out/share` is already added to the variable in the wrapper (see the content of `$(nix-build -A networkmanagerapplet)/bin/nm-applet`). Could you try running `strace nm-applet`?
