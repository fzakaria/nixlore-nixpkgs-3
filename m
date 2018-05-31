From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 31 May 2018 09:52:14 +0000
Message-ID: <41261.c393478488@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-393478488
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use mininet only within a nix-shell but I guess people would expect the `mn` python binary in path so I've added this to all-packages.nix
```
  mn = let
      mnApp = with pythonPackages; toPythonApplication mininet-python;
    in  pkgs.runCommand "mnexec-wrapper"
    { buildInputs = [ pkgs.makeWrapper ]; }
    ''
      # This wrapper prevents from polluting PATH
      makeWrapper ${mnApp}/bin/mn \
        $out/bin/mn \
        --prefix PATH : "${pkgs.telnet}/bin/telnet"

    '';

```
which fails with
`Cannot wrap '/nix/store/1n59kgfdc0x8w6xjpr58ymccaflkkz7i-mininet-2.2.2/bin/mn' because it is not an executable file`
Shouldn't toPythonApplication chmod +x python scripts in bin or do I misinterpret the error ? I pushed my changes.
