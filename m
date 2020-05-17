From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BOINC use local config only after restart
Date: Sun, 17 May 2020 01:15:14 +0000
Message-ID: <88000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88000
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have configured BOINC to use all GPUs. But when the computer is bootet, BOINC starts only with one GPU.

**To Reproduce**
Steps to reproduce the behavior:
1. Setup BOINC to use OpenCL GPU and setup project with GPU WUs (e.g. PrimeGrid)
2. add `<use_all_gpus>1</use_all_gpus>` to `/var/lib/boinc/cc_config.xml`

my full config:
```
<cc_config>
    <log_flags>
    </log_flags>
    <options>
		<report_results_immediately>1</report_results_immediately>
        <use_all_gpus>1</use_all_gpus>
    </options>
</cc_config>
```
3. restart boinc: `systemctl restart boinc`

**Expected behavior**
BOINC using config from local files

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.03.1879.91cdcf31357 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1879.91cdcf31357, nixos-hardware, nixos-unstable-20.09pre225931.32b8ed73809"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: boinc
# a list of nixos modules affected by the problem
module: services.boinc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88000
