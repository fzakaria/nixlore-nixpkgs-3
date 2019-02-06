From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools buildImage was broken by c88337
Date: Wed, 06 Feb 2019 00:13:40 +0000
Message-ID: <55290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55290
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using `dockerTools.buildImage` with a `fromImage` doesn't work right anymore after c88337c9aca9d91804da7d1d05960c88e17455c9 (and the bugfix commit a3c536fcb374387b228c7a270987d6d38d697b86).

I have a simple Docker image I'm using as a `fromImage`, which sets up a user `user` and puts some files in their home directory `/home/user`. (The exact setup doesn't matter.)

When I use `buildImage`, the files that are present in the home folder in the base image are lost. This used to work before the commits above.

### Steps to reproduce

I made this repro derivation:
```
with import <nixpkgs> {};
with dockerTools;

rec {

  baseImage = pullImage {
    imageName = "codedown/nix-base-ubuntu";
    finalImageTag = "latest";
    imageDigest = "sha256:c8b60468bff9f4f1c0ea6e1e3db6cd15a62dec0a0559a5b368b7a87faa1094e1";
    os = "linux";
    arch = "amd64";
    sha256 = "1iz0nhf13qdvyc2h1nsghbbif9y89iff4jx15dp47s9dqkcvsifm";
  };

  test = buildImage {
    name = "repro";

    fromImage = baseImage;
    tag = "latest";
    created = "now";

    config = {
      WorkingDir = "/home/user";
    };
  };
}
```
Try running
```
nix-build default.nix -A test -o test.tar.gz
docker load test.tar.gz
docker run -u root -it --rm repro bash
ls -lha /home/user
```
and compare that output to the base image:
```
docker pull codedown/nix-base-ubuntu
docker run --rm -it codedown/nix-base-ubuntu
ls -lha /home/user
```
You will see that the repro image is missing files.

CC @grahamc @djahandarie

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55290
