From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.1.5 -> 1.1.6
Date: Wed, 24 Jul 2019 07:10:05 +0000
Message-ID: <65315.c514509403@nixpkgs.nixlore.dev>
In-Reply-To: <65315@nixpkgs.nixlore.dev>
References: <65315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65315#issuecomment-514509403
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I reference it as just `mkDerivation` this does not work.
```sh
error: undefined variable 'mkDerivation' at /nixpkgs/pkgs/applications/networking/protonmail-bridge/default.nix:24:4
```
Hence I added `qt5` such that I can call `qt5.mkDerivation`, which worked (compiles and binary runs).
