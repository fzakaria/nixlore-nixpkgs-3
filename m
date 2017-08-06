From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmus is broken
Date: Sun, 06 Aug 2017 17:42:56 +0000
Message-ID: <27966.c320521269@nixpkgs.nixlore.dev>
In-Reply-To: <27966@nixpkgs.nixlore.dev>
References: <27966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27966#issuecomment-320521269
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems a few packages broke due to a commit affecting cc-wrapper 
 (somewhere around: https://github.com/NixOS/nixpkgs/commit/3739858571e24e5f5a97a0627369826b240fb8e0 ). We might need to set CPP or LD appropriately: https://github.com/NixOS/nixpkgs/issues/27916.
Is probably due to `-Wl,--export-dynamic` is the flag that passes `--export-dynamic` on to `ld`. Instead here `-Wl,--export-dynamic` is directly passed to `ld`.
