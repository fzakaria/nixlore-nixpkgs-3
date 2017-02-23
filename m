From: "izuk" <izuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Thu, 23 Feb 2017 04:54:58 +0000
Message-ID: <23074.c281894488@nixpkgs.nixlore.dev>
In-Reply-To: <23074@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#issuecomment-281894488
X-GitHub-Login: izuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a checkPhase that uses the built bazel to build and run two tests, for CPP and for Java.

I've also verified that this behaves as expected:

$ nix-env -f . -iA bazel
$ nix-shell -p gcc
$ bazel test examples/cpp/...
