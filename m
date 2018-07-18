From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubernetes: possible missing dependency
Date: Wed, 18 Jul 2018 00:15:54 +0000
Message-ID: <43708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43708
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description


I've just enabled the default kubernetes services with:
```nix
   services.kubernetes.roles = [ "master" "node" ];
```
in `configuration.nix` on a new machine using unstable.
I've had a look at the log and I spotted the following line:
```
lug 18 02:05:03 ender.lan kube-addons[8483]: /nix/store/62fqqskmfgiihzq772rsx3d3bl60z6ph-kubernetes-1.10.5/bin/.kube-addons-wrapped: line 158: awk: command not found
```
### Steps to reproduce

Enable Kubernetes on unstable and add the configuration as described above. 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.5, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d"`
 - channels(azazel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

cc @srhb
cc @johanot

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43708
