From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Tue, 13 Mar 2018 08:23:18 +0000
Message-ID: <36882.c372583566@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-372583566
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: NixOS does indeed seem to not export zpools at all on shutdown (the relevant file would be https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/zfs.nix)!

So.. This is probably a showstopper for this PR, I might verify this, but I'm pretty sure this would indeed break the installation process for anybody using zfs. This PR should therefore be delayed by at least 2 releases, while a change to export pools properly should be merged for this release.
