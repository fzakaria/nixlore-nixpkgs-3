From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sometimes nix-env is slow and use a lot of memory ~500(RES).
Date: Tue, 29 Dec 2015 12:30:23 +0000
Message-ID: <12019.c167780213@nixpkgs.nixlore.dev>
In-Reply-To: <12019@nixpkgs.nixlore.dev>
References: <12019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12019#issuecomment-167780213
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because nix uses a different approach. Using nix-env without specifying attribute name (-A) requires it to evaluate all top-level packages and inspect whether they match or not. So far there's no cache or database for these in vanilla nix. IIRC [nox](https://github.com/madjar/nox) offers a cached variant.

BTW, this issue would belong to the nix repository, so I'm closing anyway.
