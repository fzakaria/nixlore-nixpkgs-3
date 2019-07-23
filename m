From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newsboat broken in single-user mode
Date: Tue, 23 Jul 2019 18:16:11 +0000
Message-ID: <60845.c514324281@nixpkgs.nixlore.dev>
In-Reply-To: <60845@nixpkgs.nixlore.dev>
References: <60845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60845#issuecomment-514324281
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to run install it correctly with a single-user set-up.

```
$ nix-env -iA nixpkgs.newsboat
installing 'newsboat-2.16.1'
these paths will be fetched (4.12 MiB download, 29.65 MiB unpacked):
  /nix/store/1qdhqhpn6cggqa7yka0p4kka372pl0s3-json-c-0.13.1
  /nix/store/5dz4q2prci96hqsp79gn4zrmzyzsj7i7-stfl-0.24
  /nix/store/nvg2h34h3987j7rv9lvrp8isr1gj6jdz-newsboat-2.16.1
copying path '/nix/store/1qdhqhpn6cggqa7yka0p4kka372pl0s3-json-c-0.13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5dz4q2prci96hqsp79gn4zrmzyzsj7i7-stfl-0.24' from 'https://cache.nixos.org'...
copying path '/nix/store/nvg2h34h3987j7rv9lvrp8isr1gj6jdz-newsboat-2.16.1' from 'https://cache.nixos.org'...
building '/nix/store/a6al6xna48xwlnbqzwy8alf2fmcllpf3-user-environment.drv'...
created 1496 symlinks in user environment
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/5bl702li6rpdvsp6p9dh0gk9cgvk6fry-DarwinTools-1
  /nix/store/hbcf4i5qr3lx5l4sy1wdrjmm0b87p98s-nix-info
copying path '/nix/store/5bl702li6rpdvsp6p9dh0gk9cgvk6fry-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/hbcf4i5qr3lx5l4sy1wdrjmm0b87p98s-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(nick): `"home-manager, nixpkgs-19.09pre186107.6c0ed987eed"`
 - nixpkgs: `/Users/nick/.nix-defexpr/channels/nixpkgs`
```
Unlike you I do have sandboxing disabled, because of too many packages that fail when they (i think) impurely access macos frameworks.
