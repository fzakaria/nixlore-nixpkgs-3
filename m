From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reduce AsciiDoctor closure size
Date: Wed, 04 Mar 2020 16:41:10 +0000
Message-ID: <77149.c594651002@nixpkgs.nixlore.dev>
In-Reply-To: <77149@nixpkgs.nixlore.dev>
References: <77149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77149#issuecomment-594651002
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how you can test it
```
nix-build -E '(let pkgs = import <nixpkgs> {}; in pkgs.runCommandNoCC "foo" { nativeBuildInputs = [ pkgs.asciidoctor pkgs.jre ]; } '"''"'asciidoctor -r asciidoctor-diagram --failure-level WARN -v <(echo "[plantuml]"; echo ....; echo "a --> b"; echo ....; ) -o $out'"''"' )'
```
