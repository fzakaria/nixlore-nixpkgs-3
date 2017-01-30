From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides in ~/.nixpkgs/config.nix overwrites /etc/nixos/configuration.nix
Date: Mon, 30 Jan 2017 07:18:43 +0000
Message-ID: <22259.c275994241@nixpkgs.nixlore.dev>
In-Reply-To: <22259@nixpkgs.nixlore.dev>
References: <22259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22259#issuecomment-275994241
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why symlink? If it is used by configuration.nix, shouldn't apply globally? Did you mean you are importing it in `~/.nixpkgs/config.nix`?

As for merging, what is wrong with handling collisions like: any packages defined in `~/.nixpkgs/config.nix` take precedence over the ones `configuration.nix`? What would not be satisfactory about that?
