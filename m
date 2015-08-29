From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs-fast-export: don't link against librt
Date: Sat, 29 Aug 2015 17:13:14 +0000
Message-ID: <9526.c136010116@nixpkgs.nixlore.dev>
In-Reply-To: <9526@nixpkgs.nixlore.dev>
References: <9526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9526#issuecomment-136010116
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding or removing `-lrt` doesn't seem have any effect on the RPATH: it contains (just) `/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib` regardless. `librt` lives in that directory, so if `libpthread` wants to `dlopen()` it, it shouldn't have any problem doing so.
