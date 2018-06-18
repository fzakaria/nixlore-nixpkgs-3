From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to (momentarily) disable overlays ?
Date: Mon, 18 Jun 2018 05:28:03 +0000
Message-ID: <34410.c397945575@nixpkgs.nixlore.dev>
In-Reply-To: <34410@nixpkgs.nixlore.dev>
References: <34410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34410#issuecomment-397945575
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is the second time I try to disable my overlay via setting nixpkgs-overlays to "" whch ends up with
```
error: while evaluating anonymous function at /home/teto/nixpkgs3/pkgs/top-level/impure.nix:15:1, called from undefined position:
while evaluating anonymous function at /home/teto/nixpkgs3/pkgs/top-level/default.nix:20:1, called from /home/teto/nixpkgs3/pkgs/top-level/impure.nix:82:1:
while evaluating anonymous function at /home/teto/nixpkgs3/pkgs/stdenv/booter.nix:42:1, called from /home/teto/nixpkgs3/pkgs/top-level/default.nix:97:10:
while evaluating 'dfold' at /home/teto/nixpkgs3/pkgs/stdenv/booter.nix:60:27, called from /home/teto/nixpkgs3/pkgs/stdenv/booter.nix:117:4:
while evaluating 'go' at /home/teto/nixpkgs3/pkgs/stdenv/booter.nix:63:18, called from /home/teto/nixpkgs3/pkgs/stdenv/booter.nix:72:13:
while evaluating 'folder' at /home/teto/nixpkgs3/pkgs/stdenv/booter.nix:89:33, called from /home/teto/nixpkgs3/pkgs/stdenv/booter.nix:68:18:
while evaluating 'allPackages' at /home/teto/nixpkgs3/pkgs/top-level/default.nix:87:17, called from /home/teto/nixpkgs3/pkgs/stdenv/booter.nix:101:10:
while evaluating anonymous function at /home/teto/nixpkgs3/pkgs/top-level/stage.nix:12:1, called from /home/teto/nixpkgs3/pkgs/top-level/default.nix:87:26:
while evaluating 'fix' at /home/teto/nixpkgs3/lib/fixed-points.nix:19:9, called from /home/teto/nixpkgs3/pkgs/top-level/stage.nix:137:3:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:19:20:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
while evaluating 'extends' at /home/teto/nixpkgs3/lib/fixed-points.nix:44:24, called from /home/teto/nixpkgs3/lib/fixed-points.nix:44:42:
```
Can't an empty path be handled more gracefully ?
