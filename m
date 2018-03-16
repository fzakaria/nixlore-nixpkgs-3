From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ocamlPackages.findlib: two fixes
Date: Fri, 16 Mar 2018 08:00:39 +0000
Message-ID: <37161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37161
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR gathers two unrelated commits, both applied to `findlib` (aka `ocamlfind`).

The first fixes the `META` file of the `threads` library. It is required to update `lwt` to version 3.2 (and above).

The second subsumes #34981 and #34931. It adds a hook to automatically fill the `CAML_LD_LIBRARY_PATH` environment variable with paths to available libraries — provided said libraries adhere to the convention of putting their DLL files into `lib/ocaml/${ocaml.version}/site-lib/stubslibs` (what most do).

Running `nox-review` crashes `nix` ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37161
base-commit: 75fb58a8c25de1c291c6fd0c3d7165f17a729b66
