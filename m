From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Wed, 14 Mar 2018 16:06:00 +0000
Message-ID: <31263.c373077430@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-373077430
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij These issues are not exactly different -- the only thing that is "dynamic" in what we want to override in FHS environments are OpenGL drivers. For `/usr/lib` and `/lib` we can just use `nix-ld-so.cache` which would give performance improvements too and is much closer to what usual FHS-compliant OSes do. So if we somehow (for example using `libglvnd` or `libcapsule`) remove the need for `/run/opengl-driver` we don't need to use `LD_LIBRARY_PATH` inside FHS environments anymore -- in that regard those issues are very close.
