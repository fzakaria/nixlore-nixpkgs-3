From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildPythonApplication + flask in debug mode broken
Date: Tue, 17 Dec 2019 22:29:50 +0000
Message-ID: <75838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75838
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If a flask python application is packaged with buildPythonApplication and the flask application has the DEBUG mode set then the wrapper fails on execution because flask tries to debug itself and uses $0 which is the shell wrapper and not the python script in question.

```
 * Restarting with stat
  File "/nix/store/a7w5aafylk1khrpfyjhzy9394q249ffk-deezer-downloader-1.0.0/bin/deezer-run", line 2
    export PATH='/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/bin:/nix/store/a7w5aafylk1khrpfyjhzy9394q249ffk-deezer-downloader-1.0.0/bin:/nix/store/l8za759yvjwfw126rscgaj9djqsas5i5-python3.7-Flask-1.1.1/bin:/nix/store/yan5xaszd3xgizi6n4ifckb50ffpi7r5-python3.7-mutagen-1.42.0/bin:/nix/store/jvsl6f2g5v4r4s812v0q2pvc7x2clyin-python3.7-chardet-3.0.4/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
```

**To Reproduce**
```
python37Packages.buildPythonApplication rec {
[...]
```
In Python source:
```
app.config.from_mapping(
    DEBUG=True,
    TESTING=True,
    ENV="development",
)

```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.3-hardened, NixOS, 19.09.1594.fbe321e6669 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1594.fbe321e6669, nixos-unstable-20.03pre202088.e89b21504f3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75838
