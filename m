From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Fri, 23 Aug 2019 11:32:48 +0000
Message-ID: <38535.c524281818@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-524281818
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij #66992 doesn't resolve this, as the `walters` theme exhibits unexpected behavior compared to the typical ZSH defaults because it modifies values other than `PS1`.  Regardless of how usable the ZSH default theme is, I would argue that any theme being used as a default should not require a user override `RPS1`, or any other values, in order to restore expected behavior when setting a theme 

Edit: Additionally, I'd also argue that if NixOS is specifying a theme for ZSH, it should either set it for other shells as well, or not set one at all, in order to maintain consistency in this behavior
