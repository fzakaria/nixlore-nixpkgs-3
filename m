From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Tue, 29 Sep 2020 13:04:51 +0000
Message-ID: <20836.c700688526@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-700688526
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How feasible would it be to have a pre-commit hook that does the following?
The repo and version should be available via `nix-instantiate`.

```
git clone https://github.com/horst3180/arc-firefox-theme.git --branch master --single-branch
git branch --contains ed478116201678989dae2b7d0e2d15140ec0bc97 | colrm 1 2 | grep '^master$'
```
