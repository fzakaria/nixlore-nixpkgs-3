From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Add "-r" to cp to make it work under Mac OS
Date: Sat, 28 Mar 2020 17:08:24 +0000
Message-ID: <83488.c605489930@nixpkgs.nixlore.dev>
In-Reply-To: <83488@nixpkgs.nixlore.dev>
References: <83488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83488#issuecomment-605489930
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like just moving it works so adding a setup-hook similar to [`separateDebugInfo`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/separate-debug-info.sh) should be pretty straightforward.
> 
> https://gist.github.com/LnL7/506e719a5fa339520877acecd4fe3a9f

I tried to do that but it didn't work for me. E.g. on Mac OS `compgen -G` or `${debug:-out}`. Does it use a different shell? Annoying. The error might be mine but this is a timeout for me.

I found out that the dSYM files are only generated if `release = false` is specified to `buildRustCrate`. I think that is totally acceptable. Furthermore, we added additional files to the output before (e.g. dependency files which I removed now) which nobody noticed before.
