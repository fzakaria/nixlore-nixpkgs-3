From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Fri, 04 Apr 2025 15:54:43 +0000
Message-ID: <62832.c2779163772@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-2779163772
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/320462 introduced `--file` flag for `nixos-rebuild` that allow building nixos systems from a result of `nixos/lib/eval-config.nix`

this method also allows for getting pinned nixpkgs first before evaluating configuration

```nix
let
  nixpkgs = builtins.fetchTarball {
    # nixos-24.11
    url = "https://github.com/NixOS/nixpkgs/archive/44a69ed688786e98a101f02b712c313f1ade37ab.tar.gz";
    sha256 = "19q0mqqzab5n7q5smw4yryplz52n838k11afdir49db73d8qly5x";
  };
  nixosSystem = import "${nixpkgs}/nixos/lib/eval-config.nix";
in nixosSystem {
  modules = [
    # ./configuration.nix
  ];
}
```
