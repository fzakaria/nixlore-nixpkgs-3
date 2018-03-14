From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Wed, 14 Mar 2018 09:09:49 +0000
Message-ID: <36882.c372951616@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-372951616
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Implementing units to export zpools automatically on shutdown

This is easier said than done, as it will typically require unmounting all the filesystems on it, and if the root filesystem lives in the pool that could be be difficult. Some distros achieve this by pivoting back into the initramfs for shutting down, but that seems to be quite a fuss. I think just continuing to force import by default is sensible.
