From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 28 Feb 2020 12:41:53 +0000
Message-ID: <75827.c592496414@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-592496414
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of additional things I think this derivation should have:

- `export MAX_JOBS=$NIX_BUILD_CORES` in somewhere like the `preConfigure` or `preBuild`, to make it respect the `--cores` `nix-build` option.
- `cp -r $out/${python.sitePackages}/torch/share   $dev/share` in the `postInstall`. This installs the CMake exported target (I think that's what it's called), and makes things like [the example CMake build here](https://pytorch.org/tutorials/advanced/cpp_frontend.html) work, by making `find_package` work.
