From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Sun, 10 Jan 2016 17:10:24 +0000
Message-ID: <12203.c170371785@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-170371785
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can reduce the size of the jobset now, but it will inevitably begin to grow again. Should we be investigating ways to speed up evaluation? Is the bottleneck the Nix interpreter, or I/O? I suspect the latter because `hydra-eval-jobs` runs very quickly on my SSD-based laptop, but I don't have conclusive data.
