From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KSycoca database breaks when XDG_DATA_DIRS is too large
Date: Thu, 28 Apr 2016 13:26:22 +0000
Message-ID: <15044.c215422038@nixpkgs.nixlore.dev>
In-Reply-To: <15044@nixpkgs.nixlore.dev>
References: <15044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15044#issuecomment-215422038
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using nix-shell, it's actually nice that XDG_DATA_DIRS triggers a new cache. In nix-shell, XDG_DATA_DIRS points to directories in /nix/store. Those are read-only directories identified by hash values. So the cache would be permanently valid. 

A changed mtime also triggers a new cache run.
For the normal shell, $HOME/.nix-profile/share, /nix/var/nix/profiles/default/share and /run/current-system/sw/share are used. A change in the contents of those dirs should give these directories a new mtime. When the mtime changes a new cache will be created.
