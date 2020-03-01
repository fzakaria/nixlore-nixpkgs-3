From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -E doesn't work as expected
Date: Sun, 01 Mar 2020 21:23:40 +0000
Message-ID: <81422.c593147453@nixpkgs.nixlore.dev>
In-Reply-To: <81422@nixpkgs.nixlore.dev>
References: <81422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81422#issuecomment-593147453
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try
```
nix-shell -E 'with import <nixpkgs> {}; mkShell { buildInputs = [ (hello.overrideAttrs (o: { name = "q"; })) ]; }'
```
