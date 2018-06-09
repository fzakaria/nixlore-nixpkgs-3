From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: change location config file
Date: Sat, 09 Jun 2018 17:36:31 +0000
Message-ID: <41744.c395986266@nixpkgs.nixlore.dev>
In-Reply-To: <41744@nixpkgs.nixlore.dev>
References: <41744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41744#issuecomment-395986266
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the right way to do this would be to keep the config file hashed in the nix store, but have an option to symlink it in `/etc/ssh/sshd_config`, like we do with the nixos `configuration.nix` system config.
