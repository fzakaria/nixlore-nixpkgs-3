From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Thu, 18 Oct 2018 07:53:49 +0000
Message-ID: <38231.c430911211@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-430911211
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wanna merge Oni :) ? 
I handle parts of my neovim config via nixpkgs configure system which means that because it is not wrapped with the generated vimrc, oni shows some failures during startup but it's indenpendant from your package.
Anyway the vim configure system is awful. we should generate a vimrc via attrset without a module, set a nixpkgs.vimrc and let neovim UIs use that as done in 
 https://discourse.nixos.org/t/use-lib-types-system-to-merge-attrsets-without-the-module-system/534/12.

Meanwhile   `wrapNeovim = callPackage ../applications/editors/neovim/wrapper.nix { };` could be modified to add `oni = wrapNeovim { pkg= oni-unwrapped;} `
