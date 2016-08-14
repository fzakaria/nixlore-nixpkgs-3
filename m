From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Sun, 14 Aug 2016 16:13:16 +0000
Message-ID: <15096.c239681897@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-239681897
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes 

The reason I made the module system is because I had to modify NixOS sources to support my system. As a goal, I wanted to avoid modification of the NixOS sources to add any new displayManager, windowManager, desktopManager.

Thus, I absolutely wanted to avoid having an enumeration of names, as having such enumeration  is likely a hint that imply that one is not able to extend NixOS with a new displayManager, windowManager, or desktopManager.

The way the list of window managers is made in the current set of patches ( https://github.com/ericsagnes/nixpkgs/blob/3d6c83aab2c11f5c2877b517b2a528e865d37c93/nixos/modules/services/x11/window-managers/default.nix#L43 ) is a limitation to the modularity.

The reason why modularity is so important is that one can use and extend NixOS, without having to give away the ownership of the code they used to build their system, such as password, …, while having the simplicity of updating their systems, without rebasing patches.
