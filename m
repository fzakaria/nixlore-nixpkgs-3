From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbcl as installed cannot dynamically load libraries without modifying environment
Date: Sat, 13 May 2017 15:35:37 +0000
Message-ID: <6206.c301255712@nixpkgs.nixlore.dev>
In-Reply-To: <6206@nixpkgs.nixlore.dev>
References: <6206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6206#issuecomment-301255712
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, a minimalistic approach as NixPkgs manual describes could be something like:
```
with (import <nixpkgs> {});
runCommand "sbcl-with-libs" { buildInputs = [makeWrapper]; } ''
  mkdir -p "$out/bin"
  ln -s "${sbcl}/bin/sbcl" "$out/bin"
  wrapProgram "$out/bin/sbcl" --prefix LD_LIBRARY_PATH : "${openssl.lib}/lib"
''
```
Then it may be that you can just enter `nix-shell` with the necessary packages installed via `quicklispPackages` (I haven't packaged everything, but what is there is checked and can find needed FFI libraries)
