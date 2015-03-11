From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix id mismatches
Date: Wed, 11 Mar 2015 19:26:28 +0000
Message-ID: <6722.c78351398@nixpkgs.nixlore.dev>
In-Reply-To: <6722@nixpkgs.nixlore.dev>
References: <6722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6722#issuecomment-78351398
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sideline note: FWIW, grsecurity ID is _not_ unused - see https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/grsecurity/default.nix#L16 for example. AFAIR, the problem here is IDs are a NixOS only concept while the package builder needs to know a GID ahead of time to compile the kernel with `GRKERNSEC_PROC_GID`; hence this awful hack.

It's probably better to note that GID is completely reserved even if it is not mentioned syntactically.
