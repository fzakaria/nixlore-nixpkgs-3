From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace in-tree AppArmor kernel patches
Date: Wed, 18 Mar 2015 22:16:02 +0000
Message-ID: <6872.c83205323@nixpkgs.nixlore.dev>
In-Reply-To: <6872@nixpkgs.nixlore.dev>
References: <6872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6872#issuecomment-83205323
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't care about older kernels at all (I only want the latest version supported by grsecurity). That said, removing old kernels seems orthogonal to this issue; I intended this to be a functional no-op.

Two thoughts, though.
There is not much left to be removed as far as AppArmor patching is concerned, this patch makes it quite cheap and it could easily be made cheaper still.

AppArmor distributes patches for kernels 2.6.36 through 3.12 and for kernels 3.4+ there's a patch for network rule support. If those patches are in there for a reason, I'm not sure its fair to say that 3.5+ has full AppArmor support (I don't use old kernels, though, so I don't know what is actually supported).
