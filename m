From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ansible: Task runs into syntax error when using ansible_connection=netconf
Date: Fri, 18 Oct 2019 12:43:40 +0000
Message-ID: <71342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71342
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to use the junos_config ansible module with `ansible_connection=netconf`, but all tasks related to that run into a syntax error.
```
$ ansible-playbook site.yml

PLAY [junos] ************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************

TASK [Gathering Facts] **************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************
fatal: [10.0.0.1]: FAILED! => {"msg": "  File \"/nix/store/lhywf2fyp94vp6rqlrlckj0a4z83ypcm-python3.7-ansible-2.8.4/bin/ansible-connection\", line 2\n    export PATH='/nix/store/swy0p01xr0wyh907d67hkxr1g0kngcpn-python3-3.7.4/bin:/nix/store/lhywf2fyp94vp6rqlrlckj0a4z83ypcm-python3.7-ansible-2.8.4/bin:/nix/store/9518wsf3kpp3i77wg64b6za4pbpvds4v-python3.7-boto-2.49.0/bin:/nix/store/syz7l1ibn5zysxyhij1mvv1c9k6f7nld-python3.7-chardet-3.0.4/bin:/nix/store/c5m15b7b6d57bkrzxjwv9v7w6dfxiby0-python3.7-netaddr-0.7.19/bin:/nix/store/4hwnd4nr0gifbq7iisn1fa13dvvk0xmh-python3.7-jmespath-0.9.4/bin'${PATH:+':'}$PATH\n              ^\nSyntaxError: invalid syntax\n"}

PLAY RECAP **************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************************
10.0.0.1                : ok=0    changed=0    unreachable=0    failed=1    skipped=0    rescued=0    ignored=0   
```
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Install ansible and python3Packages.ncclient from unstable
```
let
  unstable = import (fetchTarball https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz) { };
in
{ nixpkgs ? import <nixpkgs> {} }:
with nixpkgs; mkShell {
  buildInputs = [ unstable.ansible unstable.python3Packages.ncclient ];
}
```
2. Create ansible playbook
```yaml
---

- name: junos
  hosts: junos
  tasks:
    - name: Retrieve Junos OS version
      junos_command:
        commands: show version
      when: ansible_network_os == 'junos'
```
3. Create inventory with junos group
4. Run `ansible-playbook play.yml`

**Expected behavior**
A netconf connection should be set up.

**Additional context**
Tested against f702ae151685e0b29f73e71dfbf8fcdcb7d903b0

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.6, NixOS, 19.09.git.32b4556c015M (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-unstable-20.03pre196836.1c40ee6fc44, nixos-19.09.840.8bf142e001b, nixos-hardware"`
 - channels(hexa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
@joamaki @costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71342
