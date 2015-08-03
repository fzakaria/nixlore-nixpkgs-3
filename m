From: "sbourlon" <sbourlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler_HEAD: hash problems due to #8567
Date: Mon, 03 Aug 2015 17:32:27 +0000
Message-ID: <9005.c127339304@nixpkgs.nixlore.dev>
In-Reply-To: <9005@nixpkgs.nixlore.dev>
References: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005#issuecomment-127339304
X-GitHub-Login: sbourlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ryantm, I got the same error.

Environment:

> $ nix-env --version
> nix-env (Nix) 1.9
> $ uname -a
> Linux november 3.19.0-16-generic #16-Ubuntu SMP Thu Apr 30 16:09:58 UTC 2015 x86_64 x86_64 x86_64 GNU/Linux
> $ nix-channel --list
> nixpkgs https://nixos.org/channels/nixpkgs-unstable

If I understand well, nix-env tries to install `ruby-2.1.3-p0-bundler-2015-01-11` but this package is not available when searching for it with `nix-env -qas ruby`. However, `ruby-2.2.2-p0-bundler-2015-01-11` exists. I am not sure which package needs  `ruby-2.1.3-p0-bundler-2015-01-11` when installing bundix but would it be possible to update its nix file to use `ruby-2.2.2-p0-bundler-2015-01-11` instead?
