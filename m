From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Fri, 21 Jul 2023 13:12:52 +0000
Message-ID: <66762.c1645567124@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-1645567124
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding openssl isn't trivial:

```
mkPoetryApplication {
  projectDir = ./.;
  python = pkgs.python3Minimal.override { openssl = pkgs.openssl; };
}
```

Results into

```
error: builder for '/nix/store/3jlwh4li4kndxs1kq99c6v1h4khyn531-python3.10-cryptography-40.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pythonRemoveTestsDir
       > pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'cffi':
       >   cffi 1.15.1 (/nix/store/8r1y609lqxmqxb1f7cfy14wmqgzi5ia5-python3.10-cffi-1.15.1/lib/python3.10/site-packages)
       >   cffi 1.15.1 (/nix/store/58kx9mp3nh47zy5567si148prx35cdqr-python3.10-cffi-1.15.1/lib/python3.10/site-packages)
       > Found duplicated packages in closure for dependency 'pycparser':
       >   pycparser 2.21 (/nix/store/6d6ljx4qsgr41fvk2ajiglci5678mrc8-python3.10-pycparser-2.21/lib/python3.10/site-packages)
       >   pycparser 2.21 (/nix/store/60hgn1k5bnsnrpzbjfcax81hb3iap7hq-python3.10-pycparser-2.21/lib/python3.10/site-packages)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/3jlwh4li4kndxs1kq99c6v1h4khyn531-python3.10-cryptography-40.0.2.drv'.
error: 1 dependencies of derivation '/nix/store/9qcq1md9s0k3lz5nyig1b8mvyrahfkh9-python3.10-secretstorage-3.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0ll1pj4fzkr1brql8gs477p02br5cz7y-python3.10-keyring-23.13.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lcl6478qwihklzq60irhpkqynn3xwry4-python3.10-poetry-1.3.2.drv' failed to build
```
