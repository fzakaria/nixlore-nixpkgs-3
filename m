From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.6 -> 0.4.8
Date: Fri, 08 Jun 2018 20:30:00 +0000
Message-ID: <41094.c395881423@nixpkgs.nixlore.dev>
In-Reply-To: <41094@nixpkgs.nixlore.dev>
References: <41094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41094#issuecomment-395881423
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/blob/951d3cc4b90406ed760e9645c33a65b0577b3a78/pkgs/build-support/rust/default.nix#L82  `cargoBuildFlags` are ignored in `checkPhase`. Don't know if that's a bug or a feature. 
Anyway, you would probably have to override `checkPhase` and try to pass the flags to `cargo test` directly. Not idea if that would work though. Can't find anything similar in nixpkgs.
