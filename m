From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Mon, 25 May 2020 07:08:26 +0000
Message-ID: <12757.c633415914@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-633415914
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more option that @emilazy pointed out but I only now understood, is to create a separate shadow XDG directories in e.g. `/run/gnome-nix` and `~/.config/gnome-nix` which consists of real directories and symlinks to the files instead of the original store paths.
This needs to be maintained on activation though, which makes it not work for nix-shell and nix-env.
