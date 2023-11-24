From: "glacambre" <glacambre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firenvim: use neovim within your browser
Date: Fri, 24 Nov 2023 05:21:09 +0000
Message-ID: <77633.c1825161828@nixpkgs.nixlore.dev>
In-Reply-To: <77633@nixpkgs.nixlore.dev>
References: <77633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77633#issuecomment-1825161828
X-GitHub-Login: glacambre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patka-123 I don't know much about Nix, but it seems that this only installs the Firenvim plugin for NeoVim and does not install its manifest (a JSON file generated through a call to `nvim --headless "+call firenvim#install(0) | q"` and that lives in `~/.mozilla/native-messaging-hosts` for Firefox, with other browsers having different installation paths). It does not seem to install the corresponding browser add-on either. Without these two things, the Neovim plugin is useless.

I don't use Nix, so I'm fine with whatever decision you guys make with regards to nix, I just wanted to let you know that at the moment, what exists in Nix is not sufficient to install Firenvim :)
