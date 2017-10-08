From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage creates images that can be pushed but not pulled from docker hub
Date: Sun, 08 Oct 2017 19:20:03 +0000
Message-ID: <30230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30230
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building a simple image with `dockerTools.buildImage`, uploading it to docker hub, then pulling it on the same machine results in the extraction progress hanging and a `tar` error.

### Steps to reproduce

nixpkgs.nix
```
let source = ''
      {
        "owner": "NixOS",
        "repo": "nixpkgs-channels",
        "rev": "3fe7cddc304abb86e61a750a4f807270c7ca7825",
        "sha256": "13z9whcylsr76z3npc8v8hxalli6jz9h3jv5z4b97cli1kp9y04k"
      }
      '';
in
import ((import <nixpkgs> {}).fetchFromGitHub (builtins.fromJSON (source)))
```
docker.nix
```
{ nixpkgs ? import ./nixpkgs.nix {}
, createdAt
, name
, tag
}:
with nixpkgs;
dockerTools.buildImage {
  inherit name tag;
  created = createdAt;
  contents = [ bash ];
  config = {
    WorkingDir = "/";
  };
}
```
1. Build the image: `nix-build docker.nix --argstr createdAt $(date --utc +%FT%TZ) --argstr name $name --argstr tag $tag`
2. Load image into docker: `docker load < result`
3. Push to docker hub: `docker push $name:$tag`
4. Remove the local image: `docker rmi $name:$tag`
5. Pull the remote image: `docker pull $name:$tag`

Result:

Image is pushed to docker hub successfully, but pulling it back again fails with:
```
156c75d01459: Error pulling image (test) from docker.io/$image, ApplyLayer exit status 1 stdout:  stderr: archive/tar: invalid tar header 
```
## Technical details

* Docker client version: Docker version 1.8.1, build 786b29d4
* Docker daemon version: 1.8.1
* System: NixOS: 15.09.1253.91371c2
* Nix version: 1.11.2
* Nixpkgs version: Pinned to nixpkgs-channels:3fe7cddc304abb86e61a750a4f807270c7ca7825
* Sandboxing enabled: No

[Edit: Missed `docker load` step]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30230
