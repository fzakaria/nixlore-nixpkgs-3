From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple layers docker images don't work
Date: Tue, 25 Jul 2017 09:19:09 +0000
Message-ID: <27632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27632
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I created an Docker image with a nix `content` and ubuntu as a base layer. When I run this image, Docker only see the base layers.

It seems this is because the base image contains an image `config.json` file which is also imported in the created image. In this case, it seems Docker uses this file instead of the `repositories` generated file.

### Steps to reproduce
Consider the file `multiple-layers.nix`:
```
{ pkgs ? import <nixpkgs> {} }:

rec {
  ubuntu = pkgs.dockerTools.pullImage {
    imageName = "ubuntu";
    imageTag = "14.04";
    sha256 = "01v514h449pmx8rggkpbrfgy3i8yy8dljrkjc5h0fdr870nsvwbg";
  };
  bash = pkgs.dockerTools.buildImage {
    name = "bash";
    contents = pkgs.bashInteractive;
  };
  bashOnUbuntu = pkgs.dockerTools.buildImage {
    name = "bashOnUbuntu";
    contents = pkgs.bashInteractive;
    fromImage = ubuntu;
  };
}
```
Then, build the image and load it
```nix-build multiple-layers.nix -A bashOnUbuntu
    docker load < ./result
    docker run bashonubuntu ls | grep nix
```
The last output is empty while it should show the nix folder.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
97544a6c38ccccdb69f32af56b2c01bbf37a4d7b
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27632
