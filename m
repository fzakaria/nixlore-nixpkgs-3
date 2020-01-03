From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: build using gcc8
Date: Fri, 03 Jan 2020 19:10:17 +0000
Message-ID: <76890.c570668428@nixpkgs.nixlore.dev>
In-Reply-To: <76890@nixpkgs.nixlore.dev>
References: <76890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76890#issuecomment-570668428
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i686 is just the [first platform](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/make-tarball.nix#L65) expressions are evaluated for, the nix-env binary is always x86_64-linux. Running `nix-env -qa --drv-path` (and presumably other evaluations) with a gcc9 based build should be enough to reproduce.
