From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to (preview) NixOS 18.03, nix-repl fails
Date: Sat, 31 Mar 2018 11:13:23 +0000
Message-ID: <38137.c377685518@nixpkgs.nixlore.dev>
In-Reply-To: <38137@nixpkgs.nixlore.dev>
References: <38137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38137#issuecomment-377685518
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This confused me too. Currently `nix-repl` has an explicit dependency on Nix 1:
` nix-repl = callPackage ../tools/package-management/nix-repl { nix = nix1; };`
 so it is unlikely to work after upgrading to Nix 2. 
We should consider dropping the `nix-repl` package altogether.
