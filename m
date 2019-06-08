From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Sat, 08 Jun 2019 20:05:02 +0000
Message-ID: <62832.c500157792@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-500157792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's an interesting approach! But may I ask how you update your Nix path then?

You would update it in the file as outlined in https://github.com/NixOS/nixpkgs/issues/35411#issuecomment-368172579

Or you can combine it with the hashing:

```bash
#!/bin/sh
nixpkgs=$(nix-build --no-out-link -E '(builtins.fetchTarball {
    url = https://github.com/NixOS/nixpkgs/archive/hash-of-the-commit-to-pin.tar.gz;
    sha256 = "checksum";
  })')

nixos-rebuild -I nixos-config=configuration.nix -I nixpkgs=$nixpkgs "$@"
```

or store the hash and url in a separate file and import it to the script through `builtins.fromJSON (builtins.readFile ./nixpkgs.json)`.
