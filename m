From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ocaml packages are not individually overridable
Date: Wed, 11 Dec 2019 08:22:25 +0000
Message-ID: <75485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75485
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing the problem that I want to use Ocaml 4.08, but the `base` package in nixpkgs (1.11.1) is incompatible with 4.08.

I wanted to use a local overlay to bump it to 1.13, but it would not get picked up by other packages, and the reason seems to be that the package set in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/janestreet/default.nix is a simple `rec`, and does _not_ take part in the global fixed-point of nix packages. Shouln’t this file take `base` as a parameter and _not_ be a `rec` set?

Is that intentionally or was it just an oversight? @vbgl?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75485
