From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: fix more warning related to loaOf deprecation
Date: Sat, 11 Jan 2020 12:02:57 +0000
Message-ID: <77501.c573310797@nixpkgs.nixlore.dev>
In-Reply-To: <77501@nixpkgs.nixlore.dev>
References: <77501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77501#issuecomment-573310797
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `home.file`, `xdg.configFile`, `xdg.dataFile` options correspond to `environment.etc` and can be handled in the same way. The `programs.ssh.matchBlocks` option is trickier and I'm not certain what the best solution would be. It could be turned back into a `listOf`, the type it had originally, but I suspect the proper type should be something along the lines of `dagOf`.
