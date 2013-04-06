From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Sat, 06 Apr 2013 12:15:09 +0000
Message-ID: <445.c15995202@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-15995202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think we should use the **profiled** version of gcc. The only drawback is that with their makefiles this forces us to single-thread build of gcc as is commented -- there's some really silly reason that the profiling output files could rewrite each other or the like... but nevertheless I think it's worth it, gcc will only get rebuilt rarely.
