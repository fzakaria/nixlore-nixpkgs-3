From: "jay-mtl" <jay-mtl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: proton-vpn 4.22.0 (pythonMetadataCheckPhase: no package metadata found for pname "proton-vpn")
Date: Fri, 25 Dec 2026 14:03:48 +0000
Message-ID: <607228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607228
X-GitHub-Login: jay-mtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05pre) — reproduced at `cdaea047fcab9e534ffff5011e32872ec500665d` (2026-12-24); still broken on master as of 2026-12-25.
- The bump that introduced it: PR #604978 "proton-vpn-cli: 1.1.2 -> 1.2.0, proton-vpn: 4.20.0 -> 4.22.0, python3Packages.proton-vpn-api-core: 6.3.0 -> 7.0.0" (merged 2026-12-21, commit `194b899eff`).

### Steps to reproduce

```bash
nix build nixpkgs#proton-vpn
```

(or any system configuration with `proton-vpn` in `environment.systemPackages`)

### Can Hydra reproduce this build failure?

Not verified — reproduces locally on x86_64-linux.

### Relevant log output

The build fails in `pythonMetadataCheckPhase` (from `pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh`):

```
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for proton-vpn
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation's pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.
```

### Analysis

- `pkgs/by-name/pr/proton-vpn/linux.nix` uses `pname = "proton-vpn"`, but the upstream project (ProtonVPN/proton-vpn-gtk-app) ships its package metadata under `proton_vpn_gtk_app`. The hook's metadata lookup for the derivation pname (`proton-vpn`) finds no matching distribution and fails.
- 4.20.0 built fine with the same metadata-check hook, so something changed in the 4.22.0 upstream packaging — the dist-info/egg-info name no longer matches the derivation pname.
- The hook provides an escape hatch — `dontCheckPythonMetadata = true` skips the phase (`if [ -z "${dontCheckPythonMetadata-}" ]`) — and works as a stopgap, but it disables the check rather than fixing the mismatch. A proper fix would align the derivation pname with the upstream normalized name (possibly an attribute rename) or have the package produce matching metadata.
- Note: PR #604978 also bumped `proton-vpn-cli` (1.1.2 → 1.2.0) and `proton-vpn-api-core` (6.3.0 → 7.0.0) — worth checking whether those have the same pname/metadata mismatch.
- More generally: since the metadata-check hook applies broadly to python packages, any package whose derivation pname diverges from the upstream distribution name will fail the same way.

cc package maintainers: @anthonyroussel @delafthi @Steinhagen @schembriaiden

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607228
