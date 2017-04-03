From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Derivation inputs determined by another derivation? (metaprogramming question)
Date: Mon, 03 Apr 2017 10:09:57 +0000
Message-ID: <24590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24590
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question about Nix programming style which I _hope_ is on topic for this repo! (Or maybe I should have posted to `nixos/nix`?)

Is there a straightforward idiom for defining derivations whose inputs are calculated dynamically e.g. where one derivation determines the inputs to another?

For example suppose that I have this file at url `http://foo.com/foo.yaml`:

```
sources:
  - http://foo.com/a.tar.gz
  - http://foo.com/b.tar.gz
  - http://foo.com/c.tar.gz
```

and now I want to write a nix expression that first "manually" fetches `http://foo.com/foo.yaml` and then also "automatically" fetches each of the sources that are listed in that file?

The use case is processing log files with nix. The simple case is to process the log from one process (e.g. `a.tar.gz`). The hard case is making it possible to define a set of processes whose logs should be processed in combination (that's what `foo.yaml` is for.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24590
