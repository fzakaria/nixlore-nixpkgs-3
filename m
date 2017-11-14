From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal nix derivation broken?
Date: Tue, 14 Nov 2017 13:54:05 +0000
Message-ID: <31622.c344265665@nixpkgs.nixlore.dev>
In-Reply-To: <31622@nixpkgs.nixlore.dev>
References: <31622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31622#issuecomment-344265665
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I just tried your example using the crystal comes from nixpkgs and cannot reproduce your problem.
Here is the `default.nix` I used:
```nix
with (import ((import <nixpkgs> {}).fetchFromGitHub {
       owner = "NixOS";
       repo = "nixpkgs";
       rev = "7ebacd1a43d7112c75555414d968be9fc4c564a4";
       sha256 = "0qr0iivkmcgngj6d88p5paa85532vsfgmaf4a15c5mgwy6dndpy6";
    }) {} );
stdenv.mkDerivation {
  name = "test";
  src = builtins.toFile "test.cr" ''
    require "http"

    HTTP::Server.new("::", 3030,
      HTTP::WebSocketHandler.new do |test|
        ws = HTTP::WebSocket.new("::", "/")
        spawn do
          ws.run
        end
      end
    ).listen
  '';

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
The `./result` binary seems fine. It starts a server and then listen at port 3030.

PS. I `nix-build` this default.nix on both NixOS and Arch, and it works on both system.
Hmm, maybe you should enable the sandbox and try again? The issue could probably be caused by something impure in the operating system.
