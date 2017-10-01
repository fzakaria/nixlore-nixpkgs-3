From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Sun, 01 Oct 2017 18:20:38 +0000
Message-ID: <29541.c333395888@nixpkgs.nixlore.dev>
In-Reply-To: <29541@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#issuecomment-333395888
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's used when using clang to build clang, see [`clangSelf`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L5362) for an example: try adding an `assert false` to the else clause and you'll see it trigger (if you change `llvmPackagesSelf` to `llvmPackages_5`, or change the 3.4 clang's else clause instead).
