From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Fri, 15 Sep 2017 10:50:45 +0000
Message-ID: <29254.c329748936@nixpkgs.nixlore.dev>
In-Reply-To: <29254@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#issuecomment-329748936
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I've tried to wrap my head around the [`apple-source-releases`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/default.nix).
I think I understand which changes would be necessary to this file to get a more current `xnu` built. As I'm however a little confused about this file, I'd hope to get some clarifications first.
Initially I thought that as there are multiple os versions listed in the `versions` attribute that we probably build different versions of all those attributes depending on the host OS.
But now that I've read through it, I have the feeling even though this is split up into all those `osx-10.11.6`, `osx-10.9.5`, ... that this os-x versions is actually only ever used in the generation of the store path, but the build is the same no matter the host version.
What is the rationale behind using:
`/nix/store/wyyddffl27q7kspvfl4d4h9yagp2smyi-xnu-osx-10.11.6` instead of `/nix/store/wyyddffl27q7kspvfl4d4h9yagp2smyi-xnu-3248.60.10`?
It seems to make this file more complicated than it actually needs to be. Can't we simply use consistent versions listed on one of those [release pages](https://opensource.apple.com/release/macos-10126.html)?
