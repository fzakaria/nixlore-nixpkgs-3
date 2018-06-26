From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 16:50:12 +0000
Message-ID: <42609.c400386039@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400386039
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, because then the resulting Bazel would not support `--xcode_version` even when run outside of Nix.

We can patch it to run `clang` from nix instead of `/usr/bin/xcrun clang` though, which should build the `xcode-locator` tool correctly.

As I mentioned above I have no way of testing all these changes though. Is the darwin image used in hydra available anywhere?
