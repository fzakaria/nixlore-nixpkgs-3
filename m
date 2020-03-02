From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: add pythonRemoveTestsDirHook
Date: Mon, 02 Mar 2020 19:01:59 +0000
Message-ID: <81538.c593563086@nixpkgs.nixlore.dev>
In-Reply-To: <81538@nixpkgs.nixlore.dev>
References: <81538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81538#issuecomment-593563086
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with current changes, this has the expected behavior:
```
[11:00:19] jon@jon-desktop /home/jon/projects/nixpkgs (avoid-test-dir)
$ NIX_PATH=nixpkgs=$PWD nix-shell -p "python38.withPackages(ps: with ps; [poetry])"

[nix-shell:/home/jon/projects/nixpkgs]$ poetry --version
Poetry version 1.0.3

[nix-shell:/home/jon/projects/nixpkgs]$ cat pkgs/development/python-modules/poetry/default.nix | grep version
  version = "1.0.3";
```
