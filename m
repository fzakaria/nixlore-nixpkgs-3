From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Thu, 13 Feb 2020 20:02:41 +0000
Message-ID: <79941.c585946307@nixpkgs.nixlore.dev>
In-Reply-To: <79941@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#issuecomment-585946307
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I don't have access to any Apple devices. If someone who uses `darwin` could play with this to try and find out what's happening, that would be fantastic. Anybody interested in bisecting it: I can post my `default.nix` I used to bisect another issue previously, but I won't have access to it until this evening.

EDIT: Here is a minimal `default.nix` I used to `nix-build` when I was bisecting. Just `git bisect good 3.0.2`, `git bisect bad 3.1.0` and go at it.
```nix
with import <nixpkgs> { };

stdenv.mkDerivation {
  name = "fish-shell";
  version = ":(";

  buildInputs = [ cmake ncurses pcre2 ];

  src = ./.;
}
```
