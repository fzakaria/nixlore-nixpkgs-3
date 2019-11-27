From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Wed, 27 Nov 2019 21:39:40 +0000
Message-ID: <73989.c559259922@nixpkgs.nixlore.dev>
In-Reply-To: <73989@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#issuecomment-559259922
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the patch to `keyutils`, this causes a mass-rebuild so I have changed the base to `staging`. This patch is required because base `keyutils` ignores symlinks in `/etc/request-key.d`, which is probably the best solution for combining multiple configurations (e.g. for CIFS + NFS).

I will make an effort to upstream this patch.
