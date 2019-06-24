From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest broken
Date: Mon, 24 Jun 2019 12:34:28 +0000
Message-ID: <37442.c504990403@nixpkgs.nixlore.dev>
In-Reply-To: <37442@nixpkgs.nixlore.dev>
References: <37442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37442#issuecomment-504990403
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revisited this today, still broken on the channel but was able to pin as originally suggested:
```nixos
(import (fetchTarball {
  url = "https://github.com/nixos/nixpkgs/archive/aea148274b531f0a0cfe66dabb74bb2f22d3d83d.tar.gz";
  sha256 = "1mfab58i8v9xbnshb0y3hi37m45g8pxm0465vm7dq0fykf71w6mc";
}) {}).haskellPackages.postgrest
```
I took the rev of a working Hydra build: https://hydra.nixos.org/build/62868373
