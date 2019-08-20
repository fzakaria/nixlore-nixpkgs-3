From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Tue, 20 Aug 2019 16:31:45 +0000
Message-ID: <66645.c523093226@nixpkgs.nixlore.dev>
In-Reply-To: <66645@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#issuecomment-523093226
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in most practical cases, where a user references this package directly, it should work. (It might work as a dependency of another? idk)

The use case I was thinking of, is when a different package references this, then the path might not have the net_snmp binaries. Only way around this (that i know of) would be to patch the source so that it uniquely finds net_snmp. Example [patch](https://github.com/jonringer/nixpkgs/blob/e6223c022b94fad4b85e88319515d6f58910b5d7/pkgs/development/python-modules/pyproj/001.proj.patch) for the package [pyproj](https://github.com/jonringer/nixpkgs/blob/e6223c022b94fad4b85e88319515d6f58910b5d7/pkgs/development/python-modules/pyproj/default.nix#L19). This way, the package doesn't go to path or other mechanisms to find the binary, it will just return the full path exactly to what it's looking for, regardless of environment.
