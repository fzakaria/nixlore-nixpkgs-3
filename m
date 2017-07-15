From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --max-jobs 16 --cores 16 downloads sequentially
Date: Sat, 15 Jul 2017 16:51:57 +0000
Message-ID: <27400.c315546832@nixpkgs.nixlore.dev>
In-Reply-To: <27400@nixpkgs.nixlore.dev>
References: <27400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27400#issuecomment-315546832
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagisa, no that's the cmdline for `bash` calling `nixos-prepare-root`

What you can try from the live CD is installing `tmux` or `screen` (whichever you're comfortable with) and `psmisc` using `nix-env`. Then, kick off the installer in one *screen* and run `pstree -p` in the other. Then hopefully you'll catch the PID for `nix-build`.

You can also use `top` (which I believe is already on the live CD) or `htop` instead of `pstree`.
