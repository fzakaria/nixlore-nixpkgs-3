From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mapnik: add optional PostgreSQL dependency for PostGIS input
Date: Thu, 20 Apr 2017 18:34:17 +0000
Message-ID: <25063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25063
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Mapnik supports PostgreSQL & PostGIS, but only builds the PostGIS input plugin if PostgreSQL is available as a build-time dependency. This adds it, but makes it optional and disabled by default.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25063
base-commit: a76841e399c377c7a3f515d7dc358593b6f45280
