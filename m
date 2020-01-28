From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declarative hydra configuration misses inputs
Date: Tue, 28 Jan 2020 17:12:50 +0000
Message-ID: <78717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78717
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I did recently update my notebook from NixOS `19.09.941.27a5ddcf747` to `19.09.1965.274e095f761`, which seems to have caused breakage in declarative hydra projects.
Despite the spec.json generating still just fine, some of the inputs contained in the `spec.json` don't show up properly on hydra.

E.g. I have a jobsets.nix that generates a json file similar to this:


```json
    ...
    "inputs": {
      "projectA": {
        "emailresponsible": false,
        "type": "git",
        "value": "/var/lib/gerrit-mirror/projectA.git master"
      },
      "projectB": {
        "emailresponsible": false,
        "type": "git",
        "value": "/var/lib/gerrit-mirror/projectB.git v1"
      },
      ...
    }
```

But in the web-interface of the jobset the configuration does only list projectA. If I re-evaluate the jobset it might be that a different subset is listed. The behaviour seems to be random.


**To Reproduce**
Set up a declarative hydra project and check that all the inputs are available both on the web-interface, as well as in the actual build. Re-running the .jobsets causes a random subset of the actual inputs to appear instead of all of them.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7, NixOS, 19.09.941.27a5ddcf747 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1965.274e095f761, nixpkgs-unstable-20.03pre210712.d8cb4ed910c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78717
