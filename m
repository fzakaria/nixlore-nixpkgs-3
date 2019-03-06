From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-2-init: directory contains user files. Symlinking may fail.
Date: Wed, 06 Mar 2019 11:38:04 +0000
Message-ID: <56932.c470075723@nixpkgs.nixlore.dev>
In-Reply-To: <56932@nixpkgs.nixlore.dev>
References: <56932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56932#issuecomment-470075723
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning being thrown is caused by the `environment.etc` module.

The following script https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/etc/setup-etc.pl#L82
is called during `stage-2-init` to make sure that `/etc` is populated with configuration files from `/nix/store`

If there is a potential conflict  (because, for example, you manually put a file in `/etc/dbus` ) it will warn you that you are touching files that might conflict with NixOS.

To find out what's up, I would suggest running `ls -al` in the warned directories, and see which files are not symlinks to stuff in the `/nix/store`
