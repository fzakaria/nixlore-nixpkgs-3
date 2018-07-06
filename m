From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The tarball job doesn't fit memory anymore
Date: Fri, 06 Jul 2018 11:57:15 +0000
Message-ID: <43015.c403012799@nixpkgs.nixlore.dev>
In-Reply-To: <43015@nixpkgs.nixlore.dev>
References: <43015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43015#issuecomment-403012799
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increased resource consumption was not confirmed, so I went ahead and merged rather quickly.  I see Hydra's evaluator occasionally running into [a similar error message](https://github.com/ivmai/bdwgc/blob/v7.6.6/alloc.c#L1260), so I'd recommend using the change there as well (unless it really gets out of RAM).

Decreasing RAM consumption can _and should_ continue nevertheless, on nix and nixpkgs front.  The evaluation checks are an extreme case, but we were apparently hitting an 8 GiB threshold, and I can imagine generally the waste of RAM/network/drive may be a deal-breaker for some potential nix* use cases...
