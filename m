From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add /nix/store with correct permissions
Date: Sat, 14 Apr 2018 14:44:59 +0000
Message-ID: <38837.r112209743@nixpkgs.nixlore.dev>
In-Reply-To: <38837@nixpkgs.nixlore.dev>
References: <38837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38837#pullrequestreview-112209743
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

One of the tests broke (buildImageWithNixDb).

```
$ nix-build nixos/release.nix -A tests.docker-tools
docker: must succeed: docker load --input='/nix/store/i8m0p37qm8k492n40z9b3fhr7mwxsphs-docker-image-nix.tar.gz'
docker# Error processing tar file(duplicates of file paths not supported):
docker: exit status 1
```
