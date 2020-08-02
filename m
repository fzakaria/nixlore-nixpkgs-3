From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Customizing vim breaks gvim and xxd symlinks
Date: Sun, 02 Aug 2020 05:30:46 +0000
Message-ID: <25970.c667630326@nixpkgs.nixlore.dev>
In-Reply-To: <25970@nixpkgs.nixlore.dev>
References: <25970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25970#issuecomment-667630326
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround I've been using since 2016 is to replace `vim_configurable` with a package whose build script, for each of the various Vim commands, makes a copy of the wrapper script that `vim_configurable.customize` produces and changes the command that the wrapper script ultimately runs: <https://github.com/8573/nixos-config/blob/2ef6dd04e63473bdc3aac4cc43b951e871a3d145/modules/programs/vim/default.nix#L77-L118>.
