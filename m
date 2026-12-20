From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add LOCALE_ARCHIVE to UNSECURE_ENVVARS
Date: Sun, 20 Dec 2026 13:53:17 +0000
Message-ID: <604526.c7887916538@nixpkgs.nixlore.dev>
In-Reply-To: <604526@nixpkgs.nixlore.dev>
References: <604526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604526#issuecomment-7887916538
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/95bbc2f0f77ff15680ae9bc7b59eb482dbea935b/nixos/modules/security/wrappers/default.nix#L24-L42
our wrapper extracts the glibc `unsecvars.h` header and reuses that. We use  `srcOnly`, which does apply all the patches, so the header our wrapper gets does have this patch and respects it. I still need to do more testing whether we actually need this, but iirc capability wrappers don't explicitly set secure execution mode after reexec
