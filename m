From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binder and pybind11 packages
Date: Fri, 21 Apr 2017 03:01:56 +0000
Message-ID: <25065.c296031999@nixpkgs.nixlore.dev>
In-Reply-To: <25065@nixpkgs.nixlore.dev>
References: <25065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25065#issuecomment-296031999
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't call myself an expert, but I've dealt with it a fair amount. Judging from their instructions, they might actually want the _source_ to clang as opposed to a precompiled library/binary? It seems odd, but you could probably just make sure to drop the source files (i.e., just refer to `.src`) in the places the binder build expects to find them. I don't know if they then just use their build system to tell `clang` to build from scratch (which would suck) or if they just need to pull out a file or two, but I'd probably start that way, see what it expects to do, and then perhaps try patching up the build to use a prebuilt clang if we can.
