From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting unFree for overriden, pinned packages
Date: Sun, 05 Apr 2020 21:03:30 +0000
Message-ID: <18527.c609482564@nixpkgs.nixlore.dev>
In-Reply-To: <18527@nixpkgs.nixlore.dev>
References: <18527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18527#issuecomment-609482564
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a solution but an alternative approach (based on #67830):
```nix
let
  unfreePredicate = (pkg: builtins.elem (builtins.parseDrvName pkg.pname).name
    [ "flashplayer-standalone" ]);
  unstable = import (builtins.fetchTarball {
    name = "nixos-unstable-2020-04-02";
    url = https://github.com/nixos/nixpkgs/archive/e20f308b8e53aad75e61ebbd211d6cdd92592b97.tar.gz;
    sha256 = "07b0mkd9gl8xk01mb3mb4bkj38nfxmfn3v14dx6zaph197mpx6w9";
  }) { config = { allowUnfreePredicate = unfreePredicate; }; };
in
{
  # ...
  environment.systemPackages = with pkgs; [
    unstable.flashplayer-standalone
  ];

}
```
