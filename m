From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Sat, 17 Oct 2020 17:59:17 +0000
Message-ID: <86242.c711057714@nixpkgs.nixlore.dev>
In-Reply-To: <86242@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#issuecomment-711057714
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think " ${HOME}/.ipfs" is the default for IPFS_PATH, but the NixOS Module uses IPFS_PATH=HOME. So in your error message, the additional ".ipfs" was the problem.
> 
> But yes, making ipfs-migrator available might be the right thing to do as long as we make sure, we don't destroy other people's fs repos by auto-upgrading, make auto-upgrade non-default or at least allow people to opt-out. That's the tricky part, I think.

I created a symlink from /var/lib/ipfs/.ipfs to /var/lib/ipfs to fix the migration. I tried setting IPFS_PATH when calling fs-repo-migration but it didn't work, so I filed a bug: https://github.com/ipfs/fs-repo-migrations/issues/110
