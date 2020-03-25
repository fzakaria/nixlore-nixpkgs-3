From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.fritzconnection: fails to build on 20.03
Date: Wed, 25 Mar 2020 22:40:14 +0000
Message-ID: <83384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83384
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
fritzconnection fails to build on 20.03.

**To Reproduce**
Tail of `nix-shell -p python3Packages.fritzconnection` output:
```
...
Executing pipInstallPhase
/build/fritzconnection-0.8.4/dist /build/fritzconnection-0.8.4
Processing ./fritzconnection-0.8.4-py3-none-any.whl
Requirement already satisfied: requests==2.22.0 in /nix/store/cif2msg8h4l9finvidfma0j0yq0mjzf9-python3.7-requests-2.22.0/lib/python3.7/site-packages (from fritzconnection==0.8.4) (2.22.0)
ERROR: Could not find a version that satisfies the requirement lxml==4.3.4 (from fritzconnection==0.8.4) (from versions: none)
ERROR: No matching distribution found for lxml==4.3.4 (from fritzconnection==0.8.4)
builder for '/nix/store/nqxx28h0sr1vfvjfps92xwjr70wwm828-python3.7-fritzconnection-0.8.4.drv' failed with exit code 1
error: build of '/nix/store/nqxx28h0sr1vfvjfps92xwjr70wwm828-python3.7-fritzconnection-0.8.4.drv' on 'ssh://builder@nixpi' failed: builder for '/nix/store/nqxx28h0sr1vfvjfps92xwjr70wwm828-python3.7-fritzconnection-0.8.4.drv' failed with exit code 1
builder for '/nix/store/nqxx28h0sr1vfvjfps92xwjr70wwm828-python3.7-fritzconnection-0.8.4.drv' failed with exit code 1
error: build of '/nix/store/nqxx28h0sr1vfvjfps92xwjr70wwm828-python3.7-fritzconnection-0.8.4.drv' failed
```

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"`:
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.109, NixOS, 20.03beta695.b2935fbecea (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta695.b2935fbecea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.fritzconnection
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83384
