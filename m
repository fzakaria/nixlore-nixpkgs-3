From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow cannot find libcusolver.so.8.0
Date: Mon, 02 Oct 2017 23:26:53 +0000
Message-ID: <29798.c333693676@nixpkgs.nixlore.dev>
In-Reply-To: <29798@nixpkgs.nixlore.dev>
References: <29798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29798#issuecomment-333693676
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a derivation that builds a working `libtensorflow_cc.so` from source with or without cuda support (I haven't tested any of the Python functionality), but it's not pretty and there's still some impurity from Bazel. If there's interest I'll clean it up a bit and stick it in a WIP PR; I'm sure there's someone out there who knows enough about Bazel to work out the remaining kinks.

I suspect getting the TF build system to be totally pure would require significant (and difficult to maintain) patches to the Bazel files, perhaps to a sufficient degree to make a Nix-specific TF build system worth considering, depending on interest and tolerance for impurity.
