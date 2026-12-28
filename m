From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.boost: build only boost::python
Date: Mon, 28 Dec 2026 19:09:24 +0000
Message-ID: <600851.r6534670435@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851#pullrequestreview-6534670435
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228190924.o-WTA7Zrg-TlY-H--HM5hG08YYDN3ZmZID7Nn64LFDo@z>

Thanks for the interesting work and your effort on this, @nim65s, much appreciated 👍 

ℹ️ When doing a `nix build .#python3.pkgs.boost` on macOS `result` contains two additional libraries `libboost_container.dylib` and `libboost_graph.dylib` and both are used by and linked from `libboost_python314.dylib`. Not sure if these are hard dependencies, yet comparing this to a `python3.pkgs.boost` built on `master` that's a lot less boost libraries being built 👏 

ℹ️ I've successfully built and used ledger with python support and and its corresponding `py` output from this PR 💯
