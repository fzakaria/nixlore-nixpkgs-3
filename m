From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: remove runtime-wrapper
Date: Sat, 22 Dec 2018 06:29:18 +0000
Message-ID: <52635.c449549429@nixpkgs.nixlore.dev>
In-Reply-To: <52635@nixpkgs.nixlore.dev>
References: <52635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52635#issuecomment-449549429
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already set LD_LIBRARY_PATH during the build. However the way it is currently build one cannot run the tests because the build is not configured for an in-tree build.
Supporting tests would mean compiling pypy twice, which is not meaningful however because one would not test the final binary that goes into production. Before It would set the sys.prefix equal to the build directory even after the installation, which is horrible broken. I started with pypy3 because I need it for my work. I can later look at the other legacy variant too.
