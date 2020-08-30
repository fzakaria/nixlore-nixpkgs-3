From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firenvim: use neovim within your browser
Date: Sun, 30 Aug 2020 17:00:26 +0000
Message-ID: <77633.c683444404@nixpkgs.nixlore.dev>
In-Reply-To: <77633@nixpkgs.nixlore.dev>
References: <77633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77633#issuecomment-683444404
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to have this plugin in Nixpkgs but I don't know how we'd implement the installation. The [`firenvim#install()`](https://github.com/glacambre/firenvim/blob/e8342a33d4cf9377044ea73563d8e61932314c5f/autoload/firenvim.vim#L448) function generates a browser plugin manifest file in `XDG_DATA_HOME` and a [a shell script](https://github.com/glacambre/firenvim/blob/e8342a33d4cf9377044ea73563d8e61932314c5f/autoload/firenvim.vim#L332). We can generate these files in the nix-store pretty easily, but is there a way to link them into `XDG_DATA_HOME` in NixOS? This might be easier to implement in [home-manager](https://github.com/rycee/home-manager)
