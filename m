From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chez: run tests during checkPhase
Date: Mon, 30 Oct 2017 01:31:13 +0000
Message-ID: <30944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30944
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chez [has tests available](https://github.com/cisco/ChezScheme/blob/19e2505fc6477fce2d1d0e61187bd504b58ea994/makefiles/Makefile-workarea.in#L26-L28) that currently don't run in checkPhase. The allx target takes quite some time (I canceled after an hour), but smaller targets like [partialx](https://github.com/cisco/ChezScheme/blob/19e2505fc6477fce2d1d0e61187bd504b58ea994/mats/Mf-base#L216-L220) might be acceptable for Hydra.

To enable full tests, run with

```nix
stdenv.mkDerivation rec {
  name = "chez-scheme-${version}";
  ...
  doCheck = true;
  checkTarget = "test";
}
```

then [check for clean logs](https://github.com/cisco/ChezScheme/blob/19e2505fc6477fce2d1d0e61187bd504b58ea994/BUILDING#L130-L133).

(Postponed from #30914, cc @thoughtpolice)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30944
