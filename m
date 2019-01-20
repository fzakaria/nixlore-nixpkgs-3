From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.31.0 shared libs are bundled with jemalloc
Date: Sun, 20 Jan 2019 14:29:53 +0000
Message-ID: <54183.c455871044@nixpkgs.nixlore.dev>
In-Reply-To: <54183@nixpkgs.nixlore.dev>
References: <54183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54183#issuecomment-455871044
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust was built with jemalloc before the commit you mention; only it was building jemalloc from the vendored sources. The right fix would probably not to remove jemalloc but to build it with --disable-initial-exec-tls (which is already possible https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/jemalloc/common.nix#L26) according to  https://github.com/jemalloc/jemalloc/issues/1237.
