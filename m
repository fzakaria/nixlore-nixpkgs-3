From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impurity causing initrd failing to build (due to filesystem/ext4)
Date: Sun, 22 May 2016 13:14:46 +0000
Message-ID: <15581.c220831808@nixpkgs.nixlore.dev>
In-Reply-To: <15581@nixpkgs.nixlore.dev>
References: <15581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15581#issuecomment-220831808
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I know it's tricky business in the general case, but AFAICT for Nix the only thing needed is a depth-first fsync of the output path before registering the paths in the SQLite database. Seems like there's even currently an undocumented option `sync-before-registering` to use the big hammer and call `sync()`, but that's likely not very performant. What dpkg seems to do in addition to `fsync` is to use `sync_file_range` to improve performance: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=605009
