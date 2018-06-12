From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: repair postFixup phase
Date: Tue, 12 Jun 2018 07:18:30 +0000
Message-ID: <41878.c396490715@nixpkgs.nixlore.dev>
In-Reply-To: <41878@nixpkgs.nixlore.dev>
References: <41878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41878#issuecomment-396490715
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me on NixOS (using this commit):
```
nix-shell -I nixpkgs="https://github.com/NixOS/nixpkgs/archive/7e1f9da6bce9352bed5cb1af829f2b6b24876f11.tar.gz" -p python36Packages.tensorflow python36 --run python
```

and then writing
```
import tensorflow
```

(This doesn't work against current master)
