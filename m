From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use pam_env to properly setup system-wide env
Date: Wed, 28 May 2014 13:16:13 +0000
Message-ID: <2692.c44404537@nixpkgs.nixlore.dev>
In-Reply-To: <2692@nixpkgs.nixlore.dev>
References: <2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2692#issuecomment-44404537
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I chose the name `systemVariables` exactly because they are now more “system” then they used to be. Previously they were set by shells rc and preserved in `sudoers` (which is basically a hacky workaround).
Now they are initialised earlier, so we get them _both_ in shells and in shell-less (that is, system) things. So, again, they are “system” because they are used almost always, even when there is no user involved.

My guess is that those variables are also available now in services, so we don't have to [pass them explicitly](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/network-filesystems/samba.nix#L67), even though I was too lazy to test this.
