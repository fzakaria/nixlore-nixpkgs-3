From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certificates do not work inside Docker image inside nix-shell
Date: Thu, 29 Nov 2018 20:17:24 +0000
Message-ID: <48211.c442978417@nixpkgs.nixlore.dev>
In-Reply-To: <48211@nixpkgs.nixlore.dev>
References: <48211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48211#issuecomment-442978417
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usually works because distros (including nixos) will link the cert bundle in a global location that is found accidentally by things like curl. Using a pure shell is supposed to reproduce a build environment where you'd have the same problem so I don't think this is something nix should implicitly inherit from the parent shell.
