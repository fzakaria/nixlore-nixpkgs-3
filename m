From: "bgsmase" <bgsmase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-base: ODBC is broken
Date: Wed, 20 Sep 2023 12:49:57 +0000
Message-ID: <54100.c1727663268@nixpkgs.nixlore.dev>
In-Reply-To: <54100@nixpkgs.nixlore.dev>
References: <54100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54100#issuecomment-1727663268
X-GitHub-Login: bgsmase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further testing I have found that adding the path to the unixODBC lib folder to LD_LIBRARY_PATH (as opposed to the sqlite-connector-odbc lib folder which I think was what was tried above) seems to fix problem. I am using nix-shell on Ubuntu 22.04 with nixpkgs rather than NixOS so maybe not exactly the same as above but using nix-shell with the following path and setting up my odbc config files now works to connect from libreoffice to my sqlite databases
```
let
  pkgs = import <nixpkgs> {};
in
  pkgs.mkShell {
    buildInputs = [
      pkgs.libreoffice-fresh
      pkgs.sqlite
      pkgs.unixODBC
      pkgs.unixODBCDrivers.sqlite
      pkgs.temurin-jre-bin-17
    ];
  shellHook =
    ''
      export ODBCSYSINI="/home/bgsmase"
      export LD_LIBRARY_PATH="/nix/store/lrz7907axnf1b17bbys9aw9089jyvppa-unixODBC-2.3.11/lib:$LD_LIBRARY_PATH"
    '';
  }

```
(I'm relatively new to Nix so this may not be the best way of doing things.)
