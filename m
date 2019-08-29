From: "indiscipline" <indiscipline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: allow multiple data directories for erasure coding
Date: Thu, 29 Aug 2019 19:23:57 +0000
Message-ID: <67684.c526326319@nixpkgs.nixlore.dev>
In-Reply-To: <67684@nixpkgs.nixlore.dev>
References: <67684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67684#issuecomment-526326319
X-GitHub-Login: indiscipline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have neither Minio nor Nix specific knowledge, but to be on the correct side, there should be an option to enable erasure coding that invalidates the single dataDir option and requires a list of paths instead. This complicates the code and I don't know sure what is the idiomatic way of dealing with mutually exclusive options in NixOS. If you think I'm on the correct track I'll read on the docs to implement it.

PS: Minio is quite blunt with this, you just provide single or multiple paths as arguments for its server and that's all.
