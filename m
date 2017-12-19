From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set buildInputs in nix-shell env
Date: Tue, 19 Dec 2017 22:11:08 +0000
Message-ID: <32821.c352901972@nixpkgs.nixlore.dev>
In-Reply-To: <32821@nixpkgs.nixlore.dev>
References: <32821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32821#issuecomment-352901972
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, `systemBuildInputs` should not be in `nativeBuildInputs` because these inputs are for the host machine, not the build machine. So if you don't want `systemBuildInputs` to go into `buildInputs`, then they should be removed entirely.
