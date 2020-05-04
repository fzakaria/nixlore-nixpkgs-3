From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Mon, 04 May 2020 14:17:09 +0000
Message-ID: <85368.c623491325@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-623491325
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reasoning behind `/home` being a subvolume is explained in https://github.com/systemd/systemd/commit/fed2b07ebc9e8694b5b326923356028f464381ce:

>  tmpfiles: make /home and /var btrfs subvolumes by default when booted up with them missing
> 
> This way the root subvolume can be left read-only easily, and variable
> and user data writable with explicit quota set.
(as per the `tmpfiles.d` docs, on non-btrfs filesystems, it'll just be a directory.)

This doesn't sound too wrong for me. I personally like to be able to use the `btrfs send/receive/snapshot` functionality for `/home`.

`/home` being the home directory for a specific user sound a bit exotic to me  - assuming overriding these directives since https://github.com/NixOS/nixpkgs/pull/85371 is possible, would using this to make it non-writable again work for you, too?
