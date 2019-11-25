From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Mon, 25 Nov 2019 15:27:28 +0000
Message-ID: <73989.c558205576@nixpkgs.nixlore.dev>
In-Reply-To: <73989@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#issuecomment-558205576
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in the issue, there are two remaining problems:

1. file uid/gids are all messed up. This can be fixed by running nfs-idmapd on the client, but [docs](https://dyn.manpages.debian.org/unstable/nfs-common/idmapd.8.en.html) suggest that this is no longer necessary as it is replaced by the nfsidmap binary. Indeed, the service is masked if `services.nfs.server.enable = false`. EDIT: This is #68106
2. It is not possible to write to files as root, even if the corresponding kerberos principal exists. This may be intended behavior.
