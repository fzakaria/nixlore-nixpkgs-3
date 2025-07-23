From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: enable PGRP_PIPE when building on recent kernels as well #77055
Date: Wed, 23 Jul 2025 13:25:30 +0000
Message-ID: <77196.c3108394175@nixpkgs.nixlore.dev>
In-Reply-To: <77196@nixpkgs.nixlore.dev>
References: <77196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77196#issuecomment-3108394175
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has been fixed upstream in bash 5.0

for reference: the patch for bash 5.x in this PR is still an improvement over the upstream fix: the upstream fix makes sure bash is built with `PGRP_PIPE` when it's being built with new kernel versions. Our fix makes sure it's built with `PGRP_PIPE` even in the (unlikely) case that you'd be building this package on a really old (<2.5, I think) kernel.
