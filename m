From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Static proot, wafHook cross compilation
Date: Mon, 08 Apr 2019 23:24:50 +0000
Message-ID: <58504.r224132311@nixpkgs.nixlore.dev>
In-Reply-To: <58504@nixpkgs.nixlore.dev>
References: <58504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58504#pullrequestreview-224132311
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should really change to use `wafFlags` because ignoring flags is a hack and waf is not a build system with a defined set of flags, developers are free to define their own `--enable-static` option. Keeping such hack would also mean that we need to maintain it with respect to all changes to `pkgsStatic`.
