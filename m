From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make nix package easier to override
Date: Fri, 28 Jun 2019 15:42:39 +0000
Message-ID: <63857.c506780733@nixpkgs.nixlore.dev>
In-Reply-To: <63857@nixpkgs.nixlore.dev>
References: <63857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63857#issuecomment-506780733
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But `fromGit` is an argument to the package function just the same as `src`:

https://github.com/NixOS/nixpkgs/blob/5f78fa399da1cbca3591930d58e2c2a68c8c8a44/pkgs/tools/package-management/nix/default.nix#L22

And this package is what is exported from the `nix/default.nix`.
```
[craig@nixos:~]$ nix repl
Welcome to Nix version 2.2.2. Type :? for help.

nix-repl> :l <nixpkgs>
Added 10082 variables.

nix-repl> nix
«derivation /nix/store/zhbk6vplc30ilng4fxh67ci01gadasl1-nix-2.2.2.drv»

nix-repl> nix.override { fromGit = true; }   
«derivation /nix/store/fn4lvdydc2v11flqfkqqbqxxbdnxvsfk-nix-2.2.2.drv»
```
:)
