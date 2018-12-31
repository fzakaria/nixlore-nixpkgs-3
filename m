From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable broken by missing `pname` attribute in vim-plugins
Date: Mon, 31 Dec 2018 12:00:57 +0000
Message-ID: <53112.c450638056@nixpkgs.nixlore.dev>
In-Reply-To: <53112@nixpkgs.nixlore.dev>
References: <53112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53112#issuecomment-450638056
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have the same problem, and #53113 did not solve the problem.

It turns out that I was using `pkgs.vimUtils.buildVimPluginFrom2Nix` to define some custom vim plugins (which nixpkgs don't have). I did not define the `pname` attribute in those plugin's derivation, and at the same time https://github.com/timokau/nixpkgs/blob/d9d9ac989ab8a6bf9a89f951857fa83f45956baa/pkgs/misc/vim-plugins/vim-utils.nix#L172 tries to access the `pname` attribute.

Maybe you should not assume that `pname` is always in plugin derivation's attribute?
