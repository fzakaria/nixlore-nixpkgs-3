From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual: umount /mnt ?
Date: Thu, 19 May 2016 08:45:37 +0000
Message-ID: <15549.c220263719@nixpkgs.nixlore.dev>
In-Reply-To: <15549@nixpkgs.nixlore.dev>
References: <15549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15549#issuecomment-220263719
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle unmounting should not be necessary, because shutdown will do it automatically. Also, `nixos-install` (via `switch-to-configuration`) will do a `sync` on the filesystem so the contents should be safe.
