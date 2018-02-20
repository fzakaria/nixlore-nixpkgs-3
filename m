From: "palmeida" <palmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/os-release is an absolute symlink but should be a relative one for e.g. systemd-nspawn
Date: Tue, 20 Feb 2018 18:38:37 +0000
Message-ID: <28833.c367075711@nixpkgs.nixlore.dev>
In-Reply-To: <28833@nixpkgs.nixlore.dev>
References: <28833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28833#issuecomment-367075711
X-GitHub-Login: palmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the goal of this issue could be achieved by setting the `environment.etc."os-release".mode` option to `"0644"`. That should copy the file instead of creating a symlink. Looking at the source, I see two possibilities to make it the default:

1.  Add an option in [etc.nix](https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/system/etc/etc.nix) to make the link relative and update the build code in [make-etc.sh](https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/system/etc/make-etc.sh) accordingly. (Alternatively, use the existing option "mode" and pass a different value to make a relative link.)
2. Edit [version.nix](https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/misc/version.nix) and set the `environment.etc."os-release".mode` option there.
