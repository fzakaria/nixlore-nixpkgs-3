From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Sun, 25 Aug 2019 03:21:38 +0000
Message-ID: <65625.c524596951@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-524596951
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the bump of jsonschema might not be compatible with the rest of the system. But you still should be able to run just the jupyterlab from overlay in isolated environment (like with nix-shell --pure).

E.g. you can always import a copy of nixpkgs with a certain set of overlays:
```nix
(import <nixpkgs> { overlays = [ (import ./myoverlay.nix) ]; }).python3Packages.jupyterlab
```
