From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KSycoca database breaks when XDG_DATA_DIRS is too large
Date: Thu, 28 Apr 2016 11:02:24 +0000
Message-ID: <15044.c215389537@nixpkgs.nixlore.dev>
In-Reply-To: <15044@nixpkgs.nixlore.dev>
References: <15044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15044#issuecomment-215389537
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out. The patch LGTM. The ksycoca cache file actually causes other problems because it is not invalidated by `nix-env -i` and (much worse) each package runs with its own XDG_DATA_DIRS, so in the long-term, I would like to disable the cache file entirely.
