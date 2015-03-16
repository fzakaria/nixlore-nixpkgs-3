From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update moderncv SHA
Date: Mon, 16 Mar 2015 09:32:45 +0000
Message-ID: <6747.c81538557@nixpkgs.nixlore.dev>
In-Reply-To: <6747@nixpkgs.nixlore.dev>
References: <6747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6747#issuecomment-81538557
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered a problem with this package after the hash change in 263ac41c187016f1d9a0d08c5af2698a2b2a15ef:
```
output path ‘/nix/store/rw04h4i99w8816y4ihjw7l7fhq33i3cr-moderntimeline.zip’ should have sha256 hash ‘0dxwybanj7qvbr69wgsllha1brq6qjsnjfff6nw4r3nijzvvh876’, instead has ‘0y2m0qd0izrfjcwrmf3nvzkqmrhkdhzbv29s4c0knksdnfgcchc8’
```
## My setup

| Key | Value |
| --- | --- |
| OS | NixOS x86_64 |
| Channel | nixos-15.05pre58357.a869c83 |

## How to reproduce

Create `default.nix` with:
```
let
  pkgs = import <nixpkgs> {};
in
  { stdenv ? pkgs.stdenv
  , texLiveFull ? pkgs.texLiveFull }:

let
  version = "1.0.0";
in
  stdenv.mkDerivation {
    name = "tex-test-${version}";
    src  = ./src;

    buildInputs = [
      texLiveFull
    ];
  }
```
Execute in the same folder:
```
$ mkdir src
$ nix-shell
```
