From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow: command line flags not recognized by Bazel 2.0
Date: Mon, 24 Feb 2020 07:35:37 +0000
Message-ID: <77771.c590197328@nixpkgs.nixlore.dev>
In-Reply-To: <77771@nixpkgs.nixlore.dev>
References: <77771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77771#issuecomment-590197328
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote this to test bazel build failures with git bisect: set NIXPKGS to your local repo and be sure that there aren't any uncommitted changes (it calls git reset after replacing the bazel with 1.2.1). https://github.com/mjlbach/nix-bisect-bazel

It seems this update is causing the build failure:
https://github.com/NixOS/nixpkgs/commit/e80a85a0579ed226698d34f6388dc1cf9e7924bb

I applied a patch and bazel 1.2.1 now builds (see #80970) 

Tensorflow will also fail until glibc is patched, see:
https://github.com/tensorflow/tensorflow/issues/33758

This is the actual patch that needs to be applied: https://github.com/tensorflow/tensorflow/compare/master...hi-ogawa:grpc-backport-pr-18950
