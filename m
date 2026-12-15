From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: copilot refuses to run because it cannot find OpenSSL 3
Date: Tue, 15 Dec 2026 18:49:39 +0000
Message-ID: <602843.c7746079010@nixpkgs.nixlore.dev>
In-Reply-To: <602843@nixpkgs.nixlore.dev>
References: <602843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602843#issuecomment-7746079010
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I unfortunately don't have the compute to make the PR rn, but I feel the solution is something akin to adding
`LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [ pkgs.openssl ];`
I see that the openssl package is added to the package.nix but I guess vscode cant find it
