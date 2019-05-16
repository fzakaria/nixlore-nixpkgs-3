From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: devede broken on 19.03
Date: Thu, 16 May 2019 01:54:37 +0000
Message-ID: <61578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61578
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `devede` package is broken in 19.03.

### Steps to reproduce
~> nix-shell -p devede --run devede_ng.py
Traceback (most recent call last):
  File "/nix/store/545kqgnp1qaz9fx5lh1vjq2341h26mps-devede-4.8.8/bin/..devede_ng.py-wrapped-wrapped", line 22, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/9jyqlkf8q1disirs79pqh5pwcdxhmd9f-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172347.7936400662b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172347.7936400662b"`
 - channels(aaron): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61578
