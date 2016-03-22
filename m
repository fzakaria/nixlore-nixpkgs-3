From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Tue, 22 Mar 2016 10:48:43 +0000
Message-ID: <14019.c199749348@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-199749348
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's that [this](https://github.com/NixOS/nixpkgs/blob/1a4ab04e298077185dd32d4594825b6e92f60a4e/pkgs/development/libraries/gtk%2B/2.x.nix#L40) is run without the input method as a plugin. We shouldn't need to use `GTK_IM_MODULE_FILE` (it's insufficient, since different values are required for gtk2 and gtk3), and the problem is the existence of `/nix/store/...-gtk+-2.24.29/lib/gtk-2.0/2.10.0/immodules.cache` (and the `3.0` version) written without an IM being installed.
