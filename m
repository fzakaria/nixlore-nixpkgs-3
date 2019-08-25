From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bees: Try all findmnt modes in service wrapper
Date: Sun, 25 Aug 2019 02:30:46 +0000
Message-ID: <67411.c524595000@nixpkgs.nixlore.dev>
In-Reply-To: <67411@nixpkgs.nixlore.dev>
References: <67411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67411#issuecomment-524595000
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Evils-Devils, ...so, where I'd start:

- `git clone https://github.com/charles-dyfis-net/nixpkgs /usr/local/testing-nixpkgs && cd /usr/local/testing-nixpkgs && git checkout bees-try-all-findmnt-modes`, adjusting the location to taste.
- In your `/etc/nixos/configuration.nix`, add something like the following:

  ```
  nixpkgs.config.packageOverrides = super: {
    bees = pkgs.callPackage /usr/local/testing-nixpkgs/pkgs/tools/filesystems/bees { };
  };
  ```

Certainly not the only approach -- one could have Nix do the checkout rather than doing it by  hand, f/e -- but it gives you a local working tree you can modify during testing.
