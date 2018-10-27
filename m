From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sat, 27 Oct 2018 02:50:28 +0000
Message-ID: <9250.c433585057@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-433585057
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573 home-manager is capable of configuring dotfiles from the NixOS configuration located at `/etc/nixos/configuration.nix`. See the home-manager module [here](https://github.com/rycee/home-manager/blob/master/nixos/default.nix)

Personally, I took it a step further. I made a [home module](https://github.com/kalbasit/system/tree/master/modules/home) (similar to NixOS modules) controlled by options under the namespace `mine`. I have another NixOS module that sets the `home-manager.users.<name>` to a function call that returns the set of options controlling the home module mentioned above. See this [host](https://github.com/kalbasit/system/blob/6e2e56c0b28d7918ff4ae4d80352b75f7c728045/hosts/hades/home.nix) as an example and I set the users [here](https://github.com/kalbasit/system/blob/6e2e56c0b28d7918ff4ae4d80352b75f7c728045/modules/nixos/general/users.nix#L84).

To give credit where credit is due, my system is inspired and based on @dustinlacewell's [dotfiles](https://github.com/dustinlacewell/dotfiles) and the IRC community.
