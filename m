From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Sat, 27 Jul 2019 21:38:24 +0000
Message-ID: <63705.c515715336@nixpkgs.nixlore.dev>
In-Reply-To: <63705@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#issuecomment-515715336
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now updated to latest release versions targeting LLVM 8.

Tested on unstable (b5f5c97f7d67a99b67731a8cfd3926f163c11857), but something seems to have changed with the openGL rpath handling; before, I thought I had `/run/opengl-driver` in `LD_LIBRARY_PATH`, but now my `LD_LIBRARY_PATH` is empty.

How do we sort this out? Any OpenCL program which loads Neo will need to access the libraries from `intel-gmmlib` and `intel-graphics-compiler`. Do we need to use `addOpenGLRunpath` on every OpenCL client executable? I hope not. Ping @abbradar @ambrop72
