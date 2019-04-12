From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: kernel: Add kernels with rt patchset
Date: Fri, 12 Apr 2019 05:13:40 +0000
Message-ID: <59268.c482439909@nixpkgs.nixlore.dev>
In-Reply-To: <59268@nixpkgs.nixlore.dev>
References: <59268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59268#issuecomment-482439909
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same concern as @grahamc already for the kernel-ck but at the same time:
- I maintain the MPTCP kernel (nix package) that I am not sure is very popular
- the rt kernel does seem useful

I think we should accept it and try to:
- move kernel definitions to a kernels.nix instead of all-packages.nix
- maybe limit the supported kernel versions to latest/before_latest (no more than 2)
- eventually add localBuild if they are a problem for the cache ?
