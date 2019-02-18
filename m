From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel-watcher 0.9.0 broken in macOS
Date: Mon, 18 Feb 2019 23:46:37 +0000
Message-ID: <55991.c464923743@nixpkgs.nixlore.dev>
In-Reply-To: <55991@nixpkgs.nixlore.dev>
References: <55991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55991#issuecomment-464923743
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen similar issues before, but I haven't been able to isolate them. `BAZEL_USE_CPP_ONLY_TOOLCHAIN` definitely covers at least some cases of this, but it won't cover invocations of native toolchains from `node-gyp` via `yarn install` via `rules_nodejs`. Maybe `rules_go` has similar issues?
