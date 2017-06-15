From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage result image created time is "47 years ago".
Date: Thu, 15 Jun 2017 11:52:38 +0000
Message-ID: <26593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26593
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With following `bare.nix`
``` nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.dockerTools.buildImage { name = "minimal"; }
 ```
and following commands
``` bash
$ nix-build bare.nix 
/nix/store/qyr8h654yhm3f9bmi19cyy6cylsgjggg-docker-image-minimal.tar.gz

$ docker load < result
ea33a194ef23: Loading layer [==========================================>] 10.24 kB/10.24 kB

$ docker images
REPOSITORY          TAG                 IMAGE ID            CREATED             SIZE
minimal             latest              8ee38dc84775        47 years ago        0 B

$ date
Thu Jun 15 19:00:30 ICT 2017
```
## Technical details

* System: NixOS: 17.09pre108553.0011f9065a (Hummingbird)
* Nix version: nix-env (Nix) 1.12pre5350_7689181e
* Nixpkgs version: "17.09pre108553.0011f9065a"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26593
