From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays breaks `nix-env -qa` (error in `callPackageWith`)
Date: Mon, 12 Nov 2018 11:34:56 +0000
Message-ID: <24820.c437848226@nixpkgs.nixlore.dev>
In-Reply-To: <24820@nixpkgs.nixlore.dev>
References: <24820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24820#issuecomment-437848226
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's `pin.nix`?

I encountered a similar error, with a slightly different message:
```
❯ nix-env -qc
error: cannot import '/nix/store/m0f6cz67jd0a4j798f24jgb2zjzqksg5-references.nix', since path '/nix/store/ch39kx18hw3z0fwdgryyys8qpsb8kx1k-references.nix.drv' is not valid, at /nix/store/v9zg9mc9zmgghm016dw3db37qfjhil60-nixos-18.09.1228.a4c4cbb613c/nixos/pkgs/build-support/replace-dependency.nix:26:16
```
which points to
```
  references = import (runCommand "references.nix" { exportReferencesGraph = [ "graph" drv ]; } ''
    (echo {
    while read path
    do
        echo "  \"$path\" = ["
        read count
        read count
        while [ "0" != "$count" ]
        do
            read ref_path
            if [ "$ref_path" != "$path" ]
            then
                echo "    (builtins.storePath $ref_path)"
            fi
            count=$(($count - 1))
        done
        echo "  ];"
    done < graph
    echo }) > $out
  '').outPath;
```
