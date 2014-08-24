From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ids: Add service user ids
Date: Sun, 24 Aug 2014 09:29:55 +0000
Message-ID: <3746.c53185532@nixpkgs.nixlore.dev>
In-Reply-To: <3746@nixpkgs.nixlore.dev>
References: <3746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3746#issuecomment-53185532
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, locking a uid/gid to a specific number is important only if these users have files on the disk. For users that don't write anything to the disk (i.e. users that just run processes and maybe write a /tmp fle), it should be fine to have the administrator create those users in `configuration.nix` himself, no?
