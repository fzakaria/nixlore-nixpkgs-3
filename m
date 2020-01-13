From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.go
Date: Mon, 13 Jan 2020 02:10:59 +0000
Message-ID: <77591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77591
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
pkgsStatic has flags for C/C++ projects to attempt a static build. Go can do this but usually needs to either 
- `CGO_ENABLED=0` : easiest if possible
- `CGO_ENABLED=0 go build -a -tags netgo -ldflags '-w -extldflags "-static"'` : if otherwise needed
- something else with musl?

### Steps
Easiest is to place `CGO_ENABLED=0` into:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/adapters.nix#L46

Another approach is for derivations (or probably buildGoPackage/buildGoModule) to detect that they are in pkgsStatic and set the proper flags/vars.

## Technical details
Pros:
- Having an automatic way to get static builds for go projects would be a nice feature, capturing some expert knowledge usable in a wide variety of packages.
- Central definition and update of flags
- musl support to produce static builds of otherwise difficult CGO projects

Cons:
- Increasing complexity in pkgsStatic environment.
- stdenv either has more language-specific details or must signal to the buildGoPackage system that a static build is needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77591
