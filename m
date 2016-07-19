From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: cherry-pick a temporary patch for darwin
Date: Tue, 19 Jul 2016 14:54:14 +0000
Message-ID: <17083.c233658604@nixpkgs.nixlore.dev>
In-Reply-To: <17083@nixpkgs.nixlore.dev>
References: <17083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17083#issuecomment-233658604
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley this is due to how fixed outputs work, they are exclusively resolved based on hash+name. Thus, if you use `nix-prefetch-url` initially, it won't matter that `fetchpatch` would produce a different output, because it won't be computed: you'll always just get the original patch downloaded by the prefetcher.

The lazy solution is to intentionally corrupt the hash to force the output to be re-computed, then copy-paste the hash from the resulting mismatch error.
