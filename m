From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: fix the build with poppler-0.67.0
Date: Wed, 01 Aug 2018 07:47:08 +0000
Message-ID: <44283.c409482754@nixpkgs.nixlore.dev>
In-Reply-To: <44283@nixpkgs.nixlore.dev>
References: <44283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44283#issuecomment-409482754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44283&attempt_id=4967c2e4-d12d-4a74-8c7b-1e252a8990ab)

Attempted: cups-filters, system-config-printer

Partial log (click to expand)
```
  File "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/lib/python3.6/wsgiref/simple_server.py", line 133, in handle
    handler.run(self.server.get_app())
  File "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/lib/python3.6/wsgiref/handlers.py", line 144, in run
    self.close()
  File "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/lib/python3.6/wsgiref/simple_server.py", line 35, in close
    self.status.split(' ',1)[0], self.bytes_sent
AttributeError: 'NoneType' object has no attribute 'split'
part1part2
cannot build derivation '/nix/store/ayb0v4z5jydm39src0h6vcnxiwn6hgmk-system-config-printer-1.5.11.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4jyl94k7l5k9s4152axk8jj9fzck4az0-cups-filters-1.20.4.drv', '/nix/store/ayb0v4z5jydm39src0h6vcnxiwn6hgmk-system-config-printer-1.5.11.drv' failed
```
