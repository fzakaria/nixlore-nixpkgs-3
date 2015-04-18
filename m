From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrandrHeads "RightOf" option generation doesn't seem to work properly.
Date: Sat, 18 Apr 2015 10:16:14 +0000
Message-ID: <7441.c94151039@nixpkgs.nixlore.dev>
In-Reply-To: <7441@nixpkgs.nixlore.dev>
References: <7441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7441#issuecomment-94151039
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to me that the accumulator resupplied should be `current ++ previous`, not `previous ++ current`:

```
  xrandrMonitorSections = let
    mkMonitor = previous: current: previous ++ singleton {
      inherit (current) name;
      value = ''
        Section "Monitor"
          Identifier "${current.name}"
          ${optionalString (previous != []) ''
          Option "RightOf" "${(head previous).name}"
          ''}
        EndSection
      '';
    };
    monitors = foldl mkMonitor [] xrandrHeads;
```

EDIT: yep

```
nix-repl> mkM' = p : c : [(c + " right of " + pkgs.lib.head p)] ++ p

nix-repl> mkM = p : c : p ++ [(c + " right of " + pkgs.lib.head p)]

nix-repl> pkgs.lib.foldl mkM ["0"] ["1" "2" "3"]
[ "0" "1 right of 0" "2 right of 0" "3 right of 0" ]

nix-repl> pkgs.lib.foldl mkM' ["0"] ["1" "2" "3"]
[ "3 right of 2 right of 1 right of 0" "2 right of 1 right of 0" "1 right of 0" "0" ]
```
