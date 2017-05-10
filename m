From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go compiler is built using clang, but buildGoPackage function then uses gcc, which can clash
Date: Wed, 10 May 2017 01:08:12 +0000
Message-ID: <25626.c300344978@nixpkgs.nixlore.dev>
In-Reply-To: <25626@nixpkgs.nixlore.dev>
References: <25626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25626#issuecomment-300344978
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From git-bisect, it is due to this commit, in particular the line https://github.com/ethereum/go-ethereum/commit/6ec81352560e3e4268855115eda9d78f6e27875f#diff-d9b21908b8e4e705df4660d35ceacfdfR40.
