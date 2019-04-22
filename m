From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support patching nixpkgs
Date: Mon, 22 Apr 2019 15:45:23 +0000
Message-ID: <59990.c485454726@nixpkgs.nixlore.dev>
In-Reply-To: <59990@nixpkgs.nixlore.dev>
References: <59990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59990#issuecomment-485454726
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk Nice to see you standardizing this patching idea you presented at NixCon a while back. I've been happily using that method on my job's nixops nixpkgs repo. I think it is great for encouraging upstreaming of contributions, because the patch is in the same format as whatever should eventually be applied to nixpkgs.

One issue we ran into is that the default `fetchpatch` implementation strips away information that is necessary for renaming files. ( https://github.com/NixOS/nixpkgs/issues/32084 ) Is that a problem with this implementation?

Our workaround is to use `fetchurl` on the patches that need to rename files, but I guess that opens us up to some instability that `fetchpatch` is trying to avoid.
