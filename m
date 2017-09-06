From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: policykit is effectively broken for programs outside the global environment
Date: Wed, 06 Sep 2017 08:32:01 +0000
Message-ID: <29048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29048
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In order to launch an application using ```pkexec```, a policy file needs to be installed which has to contain a full path to the executable. However in order for it to work, it has to reference ```/run/current-system/sw/bin/XX``` and not the actual path in ```/nix/store/fjeklfjelf```.

That means using ```gparted``` as an example, that this piece of config is bad:
```
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE policyconfig PUBLIC
"-//freedesktop//DTD PolicyKit Policy Configuration 1.0//EN"
"http://www.freedesktop.org/software/polkit/policyconfig-1.dtd">
<policyconfig>
  <action id="org.nixos.pkexec.gparted">
    <message>Authentication is required to run the GParted Partition Editor</message>
    <icon_name>gparted</icon_name>
    <defaults>
      <allow_any>auth_admin</allow_any>
      <allow_inactive>auth_admin</allow_inactive>
      <allow_active>auth_admin</allow_active>
    </defaults>
    <annotate key="org.freedesktop.policykit.exec.path">/nix/store/rqc9jlm38pzhnffssxm5nhv4md606qr8-parted-3.2/bin/gparted</annotate>
    <annotate key="org.freedesktop.policykit.exec.allow_gui">true</annotate>
  </action>
</policyconfig>
```
Instead the exec.path bit should be:
```
    <annotate key="org.freedesktop.policykit.exec.path">/run/current-system/sw/bin/gparted</annotate>
```
That of course means that we can only support programs in the global environment.

Cc @abbradar who has done a lot of work on polkit.

### Steps to reproduce

1. Install ```gparted```
2. Dump the bit above into a derivation that creates ```$out/share/polkit-1/actions/org.nixos.gparted.policy```.
2. Run ```pkexec gparted```
## Technical details

* NixOS: 17.09.git.3286c233f4M (Hummingbird)
* Nix: nix-env (Nix) 1.11.14
* nixpkgs: 17.09.git.3286c233f4M
* Sandboxing enabled:  true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29048
