From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build java-tutorial project
Date: Thu, 03 Oct 2019 12:37:19 +0000
Message-ID: <70219.c537926419@nixpkgs.nixlore.dev>
In-Reply-To: <70219@nixpkgs.nixlore.dev>
References: <70219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70219#issuecomment-537926419
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it can be solved with a custom hack as I did in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/bazel/default.nix#L106

I wonder if it may be interesting to force bazel in nixpkgs to set the `--host_javabase` and `--java_toolchain` flags by default.
