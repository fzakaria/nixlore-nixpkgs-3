From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: do not import configuration from the base image
Date: Wed, 26 Jul 2017 18:01:31 +0000
Message-ID: <27634.c318134369@nixpkgs.nixlore.dev>
In-Reply-To: <27634@nixpkgs.nixlore.dev>
References: <27634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27634#issuecomment-318134369
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified this works with a similar testcase to the one in the issue:
```
{ pkgs ? import <nixpkgs> {} }:

rec {
  ubuntu = pkgs.dockerTools.pullImage {
    imageName = "ubuntu";
    imageTag = "14.04";
    sha256 = "1gqs9xzlayaqq2wgdcp3fdg3fws50vy5a69xkxa40b0dasa9i3mk";
  };
  bash = pkgs.dockerTools.buildImage {
    name = "bash";
    contents = pkgs.bashInteractive;
  };
  bashOnUbuntu = pkgs.dockerTools.buildImage {
    name = "bash-on-ubuntu";
    contents = pkgs.bashInteractive;
    fromImage = ubuntu;
  };
}
```
```
nix-build -I nixpkgs=. test.nix
docker load < result-2
docker run bash-on-ubuntu ls | grep nix
```
