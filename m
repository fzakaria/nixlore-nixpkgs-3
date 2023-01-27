From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Fri, 27 Jan 2023 15:04:59 +0000
Message-ID: <62832.c1406628331@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-1406628331
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't really used flakes, I have preferred using plain nix/NixOS stuff..

For the record, my current solution in `configuration.nix` is:

```nix
let
  nixpkgs = builtins.fetchTarball {
    name = "nixpkgs-2023-01-10";
    # nixos-unstable branch Jan 10, 2023
    url = "https://github.com/NixOS/nixpkgs/archive/c07552f6f7d4eead7806645ec03f7f1eb71ba6bd.tar.gz";
    sha256 = "sha256:1lw6wa6akj16ia6jjqb9dhq0yx6rkxzzqsb2bjh3r3f7s138bl0q";
  };
in {
  environment.etc = {
    nixpkgs = {
      source = nixpkgs;
    };
  };
  nix.nixPath = ["nixpkgs=/etc/nixpkgs"];
}
```

Then, whenever I need to modify nixpkgs version, I do it in two steps:

1. "Install nixpkgs": Update nixpkgs and run `nixos-rebuild switch` once. This will "install" the new nixpkgs in `/etc/nixpkgs`. Note that the system was still built with the old nixpkgs, so don't make any changes to `configuration.nix` at the same time.
2. "Build the system": Update `configuration.nix` if you want/need to and run `nixos-rebuild switch`. The system is now built with the new nixpkgs.

So, instead of thinking that "I need to run `nixos-rebuild switch` twice", I like to think that I just first need to "install" the new nixpkgs as a separate step and then continue normally. Otherwise you'd might bump into an issue that your `configuration.nix` has settings that won't build with the old nixpkgs and your `nixos-rebuild switch` will fail. So, just don't put changes in both `configuration.nix` and nixpkgs at the same time, but "install" the new nixpkgs first and then build your system (with optionally changes in `configuration.nix`). I find this a decent workaround for me though not really a solution.
