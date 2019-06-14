From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On system with nsscache required "cannot find name for user"
Date: Fri, 14 Jun 2019 14:01:07 +0000
Message-ID: <36297.c502120634@nixpkgs.nixlore.dev>
In-Reply-To: <36297@nixpkgs.nixlore.dev>
References: <36297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36297#issuecomment-502120634
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @dezgeg, simply installing and enabling nscd on your distro (and disabling its caching as done in [nixpkgs' nscd.conf](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/system/nscd.conf) will cause the glibc used for nix-built packages to use whatever nss modules are available on your system, including nsscache.
