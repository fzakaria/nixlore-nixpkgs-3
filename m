From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LIBCLANG_PATH environment variable from inside .nix expression
Date: Tue, 18 Dec 2018 18:50:15 +0000
Message-ID: <52447.c448328427@nixpkgs.nixlore.dev>
In-Reply-To: <52447@nixpkgs.nixlore.dev>
References: <52447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52447#issuecomment-448328427
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding LIBCLANG_PATH="${llvmPackages.libclang}/lib"; to my electrs.nix like so
```
with import <nixpkgs> {};

rustPlatform.buildRustPackage rec {
  name = "electrs-${version}";
  version = "0.4.2";

  src = fetchFromGitHub {
    owner = "romanz";
    repo = "electrs";
    rev = "5f2d4289dcb98ef283725b3d12f8733a7b9e832b";
    sha256 = "1lqhrcyd8hdaja5k01a2banvjcbxxcwvb2p7zh05984fpzzs02gr";
  };

  cargoSha256 = "0v0cc62mx728cqfyz3x1bfh2436yiw2hkv58672j2f45cafcgp2h";

  LIBCLANG_PATH="${llvmPackages.libclang}/lib";
  buildInputs = [ clang ];

  meta = with stdenv.lib; {
    description = "An efficient re-implementation of Electrum Server in Rust ";
    homepage = https://github.com/romanz/electrs;
    maintainers = [ maintainers.tailhook ];
    platforms = platforms.all;
  };
}
```
solved the issue.

Now I'm getting an issue resulting from not having a rust nightly version.
```
warning: redundant linker flag specified for library `stdc++`

   Compiling rocksdb v0.10.1
   Compiling electrs v0.4.2 (/tmp/nix-build-electrs-0.4.2.drv-0/source)
error: Edition 2018 is unstable and only available for nightly builds of rustc.

error: Could not compile `electrs`.

To learn more, run the command again with --verbose.
builder for '/nix/store/xkzy7izkx2w86jqvpjndz992f8m05h8v-electrs-0.4.2.drv' failed with exit code 101
```
What is the easiest way to integrate rust nightly into a nix expression?
