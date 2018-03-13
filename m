From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Tue, 13 Mar 2018 20:40:17 +0000
Message-ID: <36882.c372810798@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-372810798
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you properly `umount` and `zpool export tank` the pool from the installer, then the fresh install can boot with forceimport set to false

but if you fail to export the pool and just `shutdown -h now`, it will just hang in the initrd and never boot
