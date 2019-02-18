From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRustCrate support editions
Date: Mon, 18 Feb 2019 00:28:03 +0000
Message-ID: <55972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55972
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is my initial version of editions support. I have a local change to `carnix` that also exposed the edition field (if availabe). I can finally build my private projects again that have dependencies with an `edition = 2018` field in the `Cargo.toml`. \o/

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I am currently unable to apply / upload / propose the changes to carnix since my account is never created (tried months ago, tried now, …). One of the patches I wrote is below (the one for this PR; the other one crashes pijul :/). (cc @P-E-Meunier)
```

$ pijul patch 8pcBAtmobyqgYGqkvTieAvQKnxshTwQL2XXPhxbASRPdUAuhUaSNASMjxpqUcbmQnKPkLrYZFYLKPrRWsbfRiaZK
In "["src", "krate.rs"]":
From line 39:
+     pub edition: Option<String>,
In "["src", "output.rs"]":
From line 1013:
+
+         if let Some(ref edition) = meta.edition {
+             writeln!(w, "{}  edition = {};", indent, edition)?;
+         }
In "["src", "prefetch.rs"]":
From line 101:
+         let edition = v.get("package").and_then(|p| p.get("edition").map(|s| s.to_string()));
In "["src", "prefetch.rs"]":
From line 134:
+             edition
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55972
base-commit: fdc9cbb793c8a90bda0e25acd3fa38ef0200a001
