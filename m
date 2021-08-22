From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Customizing vim breaks gvim and xxd symlinks
Date: Sun, 22 Aug 2021 00:43:14 +0000
Message-ID: <25970.c903194552@nixpkgs.nixlore.dev>
In-Reply-To: <25970@nixpkgs.nixlore.dev>
References: <25970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25970#issuecomment-903194552
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure the way to fix this is to pass `wrapGui = true`: https://github.com/NixOS/nixpkgs/blob/1c145df9ae6f06d96e1e3127011ec3513b09dd3e/pkgs/misc/vim-plugins/vim-utils.nix#L438 (though I have only tested with home-manager's home.packages, not environment.systemPackages, so there could be some difference).
