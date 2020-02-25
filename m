From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLayeredImage: Allow empty store, no paths to add
Date: Tue, 25 Feb 2020 08:14:03 +0000
Message-ID: <80921.c590739359@nixpkgs.nixlore.dev>
In-Reply-To: <80921@nixpkgs.nixlore.dev>
References: <80921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80921#issuecomment-590739359
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth that's not ideally at all, but currently, we add an example image in `pkgs/build-support/docker/examples.nix` and we use this image in the NixOS test `nixos/tests/docker-tools.nix`.
Basically, you'd have to add an example image without any path and `docker load` this image in the test to ensure the image can be loaded by Docker.
The commit baa78de59403a69936bd9fc4709707d600926308 can be used as example.
