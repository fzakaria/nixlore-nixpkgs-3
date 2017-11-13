From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crystal nix derivation broken?
Date: Mon, 13 Nov 2017 20:33:25 +0000
Message-ID: <31622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31622
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/crystal-lang/crystal/issues/5279

### Steps to reproduce
With my nix derivation.
```Nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "crystal";

  src = fetchFromGitHub {
    owner   = "crystal-lang";
    repo    = "crystal";
    rev     = "c9fac5645af477f1be5aedf885e3cd8202cb4803";
    sha256  = "0syb63m8jk32493whv2d712dl7j5mhxmd86ga0z5d6pk5zmdxdpc";
  };

  buildInputs = [
    llvm_5
    pcre
    boehmgc
    libevent
    openssl
  ];

  meta = with stdenv.lib; {
    description = "The Crystal Programming Language";
    platforms = platforms.linux;
  };
}
```
```
nix-shell
make
.build/crystal path_to_example_code
./example_binary
```
With installed crystal package from nixpkgs.
default.nix
```Nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "test";
  src = ./test.cr;

  buildInputs = [
    crystal
    openssl
    zlib
  ];

  buildCommand = ''
    crystal build --no-color $src -o $out
  '';
}
```
test.cr
```Crystal
require "http"

HTTP::Server.new("::", 3030,
	HTTP::WebSocketHandler.new do |test|
		ws = HTTP::WebSocket.new("::", "/")
		spawn do
			ws.run
		end
	end
).listen
```
Run
```
nix-build
```
Can't compile code. Logs - https://gist.github.com/MrSorcus/8235111bf53e283388c3d6013804f08e

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`18.03pre120031.7ebacd1a43 (Impala)`
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.15`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"18.03pre120031.7ebacd1a43"`
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31622
