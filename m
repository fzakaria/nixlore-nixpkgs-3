From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Assumed value of MB_LEN_MAX wrong with clang
Date: Sat, 18 Apr 2020 18:01:24 +0000
Message-ID: <26334.c615914300@nixpkgs.nixlore.dev>
In-Reply-To: <26334@nixpkgs.nixlore.dev>
References: <26334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26334#issuecomment-615914300
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're running into this while building rustc manually:
```
nix-shell -E 'with import <nixpkgs> {}; clangStdenv.mkDerivation { name = "name"; hardeningDisable = [ "all" ]; buildInputs = [patchelf ncurses zlib libxml2 lld ninja clang]; }'
```
