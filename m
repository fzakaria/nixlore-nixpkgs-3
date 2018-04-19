From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --chroot option
Date: Thu, 19 Apr 2018 06:48:45 +0000
Message-ID: <34033.c382629137@nixpkgs.nixlore.dev>
In-Reply-To: <34033@nixpkgs.nixlore.dev>
References: <34033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34033#issuecomment-382629137
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos-install's man page mentions the `--chroot` option, but it isn't currently implemented! This is quite confusing. Can we merge the code that re-enables it (https://github.com/NixOS/nixpkgs/commit/186c120bed6b5d4a9b1549159aa567005402000c)?

Luckily, there is now the separate `nixos-enter` utility that has the same functionality. So I suppose the proper course of actions would be to re-enable `nixos-install --chroot` but add a deprecation warning that points to `nixos-enter`.
