From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openclonk 8.1
Date: Fri, 30 Mar 2018 16:28:46 +0000
Message-ID: <37908.c377563355@nixpkgs.nixlore.dev>
In-Reply-To: <37908@nixpkgs.nixlore.dev>
References: <37908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37908#issuecomment-377563355
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating OpenClonk! The overall result is exactly what we expect to happen. OC on Mac doesn't work because we currently don't have any Mac developers  (although it does build successfully with XCode, I don't know what's wrong with nix's clang). While we fixed the issue with requiring SSE on all platforms, OC won't work on ARM in any case because OC requires OpenGL 3.2, but there is only OpenGL ES available there.

So I suggest you disable building openclonk on everything but x86 Linux.
