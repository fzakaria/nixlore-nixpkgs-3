From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Visual Studio Code editor
Date: Sun, 20 Aug 2017 15:26:00 +0000
Message-ID: <14354.c323591927@nixpkgs.nixlore.dev>
In-Reply-To: <14354@nixpkgs.nixlore.dev>
References: <14354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14354#issuecomment-323591927
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What worked for me was:
* manually creating folder/file `~/.config/nixpkgs/config.nix` and adding `{ allowUnfree = true; }` to it
* `~/.nix-channels` needs to have channel `https://nixos.org/channels/nixos-unstable nixos` to get latest version  of VS Code
* run `nix-channel --update` after modifying the `~/.nix-channels` file
* running `nix-env -f '<nixpkgs>' -iA vscode` to install it
* change KDE command line to `code --user-data-dir=~/.config/Code/`

Thanks to the helpful people in Freenode #nixos: rycee, Fare, sphalerite
