From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curaLulzbot version
Date: Sat, 13 Jul 2019 14:26:33 +0000
Message-ID: <64469.c511126145@nixpkgs.nixlore.dev>
In-Reply-To: <64469@nixpkgs.nixlore.dev>
References: <64469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64469#issuecomment-511126145
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jrobinson-uk The one-line command to try this out would be:
```
nix run -f https://github.com/charles-dyfis-net/nixpkgs/archive/modernize-cura-lulzbot.tar.gz curaLulzbot -c cura-lulzbot
```
You could also manually clone the git repository of the PR and build it:
```
git clone https://github.com/charles-dyfis-net/nixpkgs
cd nixpkgs
git checkout modernize-cura-lulzbot
nix-build -A curaLulzbot
./result/bin/cura-lulzbot
```
But `curaLulzbot` [failed to build when I just tried it](https://github.com/NixOS/nixpkgs/pull/61054/files#r303207234), so please wait a bit.

EDIT: the cura binary is apparently called `cura-lulzbot`
