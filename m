From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadence doesn't see jack
Date: Fri, 28 Feb 2020 09:39:42 +0000
Message-ID: <55574.c592432223@nixpkgs.nixlore.dev>
In-Reply-To: <55574@nixpkgs.nixlore.dev>
References: <55574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55574#issuecomment-592432223
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The issue is a breaking ABI . The jack server and the clients have to be compiled against the same toolchain. So if you use a nixos cached client, like zynaddsubfx with a libjack2's jackdbus from nixpkgs cache, you'll get such errors : 

before : nixos cache /nix/store/7l573r73dqfisf6mjngsyg2xg3dsfvc9-zynaddsubfx-3.0.5/bin/zynaddsubfx 
```
Cannot read socket fd = 3 err = No such file or directory
CheckRes error
Could not read result type = 22
Client name = temp-client conflits with another running client
Cannot connect to the server

```
after install from nixpkgs : /nix/store/sqb7cjb0gjv503k8nrpqjz0fi11r6qgq-zynaddsubfx-3.0.5/bin/zynaddsubfx 

```
Starting Audio: JACK
Jack buffer resized
Audio Started
```
