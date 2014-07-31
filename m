From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Change the way we check btrfs filesystems
Date: Thu, 31 Jul 2014 09:51:30 +0000
Message-ID: <2566.c50739107@nixpkgs.nixlore.dev>
In-Reply-To: <2566@nixpkgs.nixlore.dev>
References: <2566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2566#issuecomment-50739107
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no reason to run btrfs check without --repair during boot, it only takes time.
For other filesystems a quick check will mark a volume as OK after an unsuccessful shutdown, for btrfs there's no such thing, it's all built-in during mounting.

If there's really something wrong with the filesystem (as in: it doesn't get fixed automatically by mounting and mounting fails), you need --repair, but you should do that very carefully yourself, not automatically in any case.
