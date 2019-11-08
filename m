From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: remove redundant dependency on network.target
Date: Fri, 08 Nov 2019 21:25:50 +0000
Message-ID: <73061.c551995410@nixpkgs.nixlore.dev>
In-Reply-To: <73061@nixpkgs.nixlore.dev>
References: <73061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73061#issuecomment-551995410
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You meant to say that `samba-smbd.service`, `samba-nmbd.service` and `samba-winbind.service` are part of `samba.target`, which already has an `After=network.target`, right?

https://github.com/NixOS/nixpkgs/blob/a8b2e302c66f6e1c2186508aef58526976804ed3/nixos/modules/services/network-filesystems/samba.nix#L232

That's indeed correct, so the `after = [ "network.target" ];` in https://github.com/NixOS/nixpkgs/blob/a8b2e302c66f6e1c2186508aef58526976804ed3/nixos/modules/services/network-filesystems/samba.nix#L48 is redundant, and can be removed.

I however don't understand your last 3 comments, sorry. I'm fine to merge this PR, if we change the commit message to explain the redundancy. WDYT?
