From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux 3.2-3.7: enable NFS_FSCACHE and CIFS_FSCACHE
Date: Wed, 09 Jan 2013 17:43:51 +0000
Message-ID: <253.c12057218@nixpkgs.nixlore.dev>
In-Reply-To: <253@nixpkgs.nixlore.dev>
References: <253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253#issuecomment-12057218
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not zero local caching, the nfs client still has its own cache (attributes etc). And the Linux VFS caches stuff. But the NFS_FSCACHE enables support for using the fsc option for nfs mounts, which makes the nfs client utilise the fscache module which in turn can utilise the cachefiles daemon to cache file data on a local backing device. So in addition to these kernel configs, you also need to load the fscache and cachefiles modules, and run the cachefilesd daemon. I have Nix expressions for both the cachefilesd program, and the required NixOS service, and I will commit them when I have done some more testing.
