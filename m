From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: `dontFixLibtool = false` deactivates stripping
Date: Thu, 09 Jan 2020 06:03:07 +0000
Message-ID: <77289.c572403770@nixpkgs.nixlore.dev>
In-Reply-To: <77289@nixpkgs.nixlore.dev>
References: <77289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77289#issuecomment-572403770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does not sound right. Nix converts `false` to an empty string so it should not run.
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.runCommand "test-bool" {
  dontFixLibtool = false;
} ''
  if [ -z "''${dontFixLibtool:-}" ]; then
      echo "dontFixLibtool=''${dontFixLibtool:-} means fixing libtool"
  else
      echo "dontFixLibtool=''${dontFixLibtool:-} means not fixing libtool"
  fi
''
```
produces
```
dontFixLibtool= means fixing libtool
```
