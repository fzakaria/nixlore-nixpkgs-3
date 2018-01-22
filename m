From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage sometimes fails to build the image
Date: Mon, 22 Jan 2018 11:08:14 +0000
Message-ID: <34137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34137
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An Hydra server builds some Docker images by using `dockerTools.buildImage` on 17.09. It sometimes fails to build the image with the following log message:
```
Unpacking base image...
Adding layer...
tar: Removing leading `/' from member names
tar: /nix/store: file changed as we read it
tar: Removing leading `/' from hard link targets
builder for ‘/nix/store/092rh1dq17zck0txi4wq01g9y1v996dgq-docker-image-control.tar.gz.drv’ failed with exit code 1
```
If I manually restart the build, it works...
It seems to me it is failing there https://github.com/NixOS/nixpkgs/blob/release-17.09/pkgs/build-support/docker/default.nix#L492.

I noticed the `layer` attribute is `passthru` in the build derivation. I don't understand why it is done like this, and if it could explain this strange error. This attribute set is set here https://github.com/NixOS/nixpkgs/blob/release-17.09/pkgs/build-support/docker/default.nix#L432.

Why the `layer` attribute is in the `passthru` attribute set?
Any other idea why it sometime fails?

Note I'm not able to reproduce this issue while it often occurs on my Hydra server.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34137
