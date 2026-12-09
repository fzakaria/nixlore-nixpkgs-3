From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Wed, 09 Dec 2026 23:49:22 +0000
Message-ID: <565511.c7569741055@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#issuecomment-7569741055
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209234922.i8GHR4FOAb5IpyEXgT4WXr8nGVLJQDM6ynTf7XC8bLU@z>

Data point: Bazel's `tools/test/generate-xml.sh` runs `cat "$1" | encode_stream`, where `encode_stream` does `LC_ALL=C sed`, once per test. On aarch64-darwin (macOS 27.2) with `sandbox = false`, verible (616 tests) failed 4/4 runs with this segfault; with this PR on top of #599663, all 616 tests pass.
