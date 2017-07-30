From: "ChrisPenner" <ChrisPenner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Sun, 30 Jul 2017 23:14:16 +0000
Message-ID: <15995.c318936873@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-318936873
X-GitHub-Login: ChrisPenner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This whole thing is still a bit of an issue for me, but I got moving by running `stack build intero` with the following `stack.yaml`

```yaml
resolver: lts-8.18

nix:
  enable: true
  packages:
    - libcxx
    - icu
    - gcc
    - ncurses

packages:
- '.'

extra-deps: []

flags: {}

extra-package-dbs: []
```
