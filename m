From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use gcc7?
Date: Sat, 07 Oct 2017 04:10:28 +0000
Message-ID: <30179.c334908931@nixpkgs.nixlore.dev>
In-Reply-To: <30179@nixpkgs.nixlore.dev>
References: <30179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30179#issuecomment-334908931
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gcc7 is not a part of the 17.03 release. You can set another nixpkgs version in your `default.nix` like this:

```
with import (builtins.fetchTarball "https://nixos.org/channels/nixos-17.09-small/nixexprs.tar.xz") {};

stdenv.mkDerivation rec {
  name = "project";
  buildInputs = [ gcc7 ];
  src = ./.;
}
```
