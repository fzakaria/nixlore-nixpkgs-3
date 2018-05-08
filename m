From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geant4 derivations cannot be built in a sandbox
Date: Tue, 08 May 2018 02:31:22 +0000
Message-ID: <39766.c387265356@nixpkgs.nixlore.dev>
In-Reply-To: <39766@nixpkgs.nixlore.dev>
References: <39766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39766#issuecomment-387265356
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like
```nix
builtins.listToAttrs (map (a: { inherit (a) name; value = mkDataset a; }) [ { name = "G4NDL"; version = "4.5"; envvar = "NEUTRONHP"; } ])
```
