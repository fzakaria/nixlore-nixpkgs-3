From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: 2017.11 -> 2018.03, cross fixes, Rock64 support
Date: Thu, 08 Mar 2018 18:30:17 +0000
Message-ID: <36232.c371579213@nixpkgs.nixlore.dev>
In-Reply-To: <36232@nixpkgs.nixlore.dev>
References: <36232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36232#issuecomment-371579213
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that was the case before, because `platforms` would be compared against the build platform. This would prevent Hydra from building the packages, but it would also prevent me from cross compiling them. My current hack does not set `platforms`, which allows me to cross compile the packages locally, but prevents Hydra from trying to build them by setting `hydraPlatforms`.

On second thought, there's really no need for this hack because, until this issue is fixed, I can just set `NIXPKGS_ALLOW_BROKEN` if I want to cross-compile, so I decided to remove the hack to make things cleaner.
