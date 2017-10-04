From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtbase: fix darwin build so qtdeclarative can build
Date: Wed, 04 Oct 2017 17:09:55 +0000
Message-ID: <29812.c334224553@nixpkgs.nixlore.dev>
In-Reply-To: <29812@nixpkgs.nixlore.dev>
References: <29812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29812#issuecomment-334224553
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@j-hao Hmm, maybe the minimal sandbox is only used when build user separation is enabled. Are you using the nix-daemon?

It's probably trying to make a setuid binary, that's not allowed in a build sandbox.
