From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set buildInputs in nix-shell env
Date: Wed, 20 Dec 2017 19:58:12 +0000
Message-ID: <32821.c353166981@nixpkgs.nixlore.dev>
In-Reply-To: <32821@nixpkgs.nixlore.dev>
References: <32821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32821#issuecomment-353166981
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case, `systemBuildInputs` should not be in `nativeBuildInputs` because these inputs are for the host machine, not the build machine. So if you don't want `systemBuildInputs` to go into `buildInputs`, then they should be removed entirely.

You are right, that is a good point. Let's fix that issue now and worry about whether to remove them entirely or not in a separate PR.
