From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openexr: fix cross-compilation
Date: Mon, 13 May 2019 16:05:59 +0000
Message-ID: <61245.c491885339@nixpkgs.nixlore.dev>
In-Reply-To: <61245@nixpkgs.nixlore.dev>
References: <61245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61245#issuecomment-491885339
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see what's going wrong here. On my machine, I had `binfmt_misc` support for the platform I was trying to compile to, so I was able to run the `./b44ExpLogTable` fine. However, on ofBorg, it is trying to run it without `binfmt_misc`. So we need to compile part of this project on the host platform, to generate all the sources. I'll see what I can do.
