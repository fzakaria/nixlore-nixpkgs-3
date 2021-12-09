From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace `command-not-found' with nix-index
Date: Thu, 09 Dec 2021 13:27:48 +0000
Message-ID: <39789.c989852476@nixpkgs.nixlore.dev>
In-Reply-To: <39789@nixpkgs.nixlore.dev>
References: <39789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39789#issuecomment-989852476
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who found this from search and want to use nix-index and already use home-manager, `programs.nix-index.enable = true;` is all you need.

https://nix-community.github.io/home-manager/options.html#opt-programs.nix-index.enable

If you would also like to pin your system nixpkgs to the one in your flake.nix, it seems to be as easy as `nix.nixPath = [ "nixpkgs=${nixpkgs}" ];`. Not quite the same as setting the channel but I don't see a way to do that.
