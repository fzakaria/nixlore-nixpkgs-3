From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler: hash mismatch of source
Date: Fri, 20 Feb 2015 16:59:52 +0000
Message-ID: <6326.c75273622@nixpkgs.nixlore.dev>
In-Reply-To: <6326@nixpkgs.nixlore.dev>
References: <6326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6326#issuecomment-75273622
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rzetterberg Do you have chroot builds enabled? (`nix.useChroot = true;` in `/etc/nixos/configuration.nix`)

I forget just how impure non-chroot builds are... but a hunch is that custom git hooks could be polluting the checkout. (I think that `$HOME` is set either way, so I sorta doubt this hunch of mine.)
