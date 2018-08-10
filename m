From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: dont inconditionnally include glibc
Date: Fri, 10 Aug 2018 06:51:22 +0000
Message-ID: <44538.c411992455@nixpkgs.nixlore.dev>
In-Reply-To: <44538@nixpkgs.nixlore.dev>
References: <44538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44538#issuecomment-411992455
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized I did not need -nostdinc after all and as this kind of PRs are really time consuming since I don't have my custom hydra, I'll leave it on hold and hope someone picks it up.
It might be more elegant to export from add_flags.sh `NIX_@infixSalt@_CFLAGS_LIBC` and then decide in wrapper-cc.sh wether to add libc flags to NIX_@infixSalt@_ CFLAGS_COMPILE.

The call `source add-flags.sh $param1 $param2" is also bash specific (not available in sh).
