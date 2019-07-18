From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-1.1.0
Date: Thu, 18 Jul 2019 02:08:15 +0000
Message-ID: <63073.c512635740@nixpkgs.nixlore.dev>
In-Reply-To: <63073@nixpkgs.nixlore.dev>
References: <63073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63073#issuecomment-512635740
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into a little infrastructure hitch, so I'm a little delayed. PR's ETA will be tomorrow.

@tbenst: I did not see your magma PR, very cool! As someone who has run into issues with magma, I would ask that you turn `magma/default.nix` into a `magma/generic.nix` and export the last two or three magma version, but perhaps this 2.5 derivation will work out of the box.

RE: FBGEMM -- I actually tried to build this directly from https://github.com/pytorch/FBGEMM with the commit you referenced in https://gist.github.com/tbenst/15495f97ffe2a71dc18c49e247af8f51 This way there is no `setup.py` intermediary. I may have also tried the asmjit `fetchFromGitHub` bit from that gist. Unfortunately, I decided it was more than a day's worth of work figuring out how nix interacts with cmake, so I opted to punt. Specifically, I was unable to get `export ASMJIT_SRC_DIR=${amsjit}/src` to be understood by cmake.
