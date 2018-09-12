From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ecryptfs is broken with NixOS 18.03
Date: Wed, 12 Sep 2018 18:04:20 +0000
Message-ID: <46575.c420743388@nixpkgs.nixlore.dev>
In-Reply-To: <46575@nixpkgs.nixlore.dev>
References: <46575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46575#issuecomment-420743388
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

suid wrappers aren't created just by putting into `systemPackages` or by using `nix-env -i`.  You want to put `boot.supportedFilesystems = [ "ecryptfs" ];` into your `configuration.nix`.
