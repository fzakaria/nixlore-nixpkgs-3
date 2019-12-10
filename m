From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not install both opencv-python and gym
Date: Tue, 10 Dec 2019 18:26:45 +0000
Message-ID: <75428.c564167927@nixpkgs.nixlore.dev>
In-Reply-To: <75428@nixpkgs.nixlore.dev>
References: <75428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75428#issuecomment-564167927
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` does not *install* packages. Packages are built and inserted in the store, and you then get an environment so you can work with that or those packages. Nesting `nix-shell` with `withPackages` invocations is not supported, you need to instead define only one environment.
