From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minikube fails to start on NixOS 18.03
Date: Sat, 24 Mar 2018 02:42:27 +0000
Message-ID: <37721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37721
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm unable to start a minikube cluster since switching to the 18.03 channel; it looks like there's a `/bin/bash` hardcoded somewhere.

### Steps to reproduce

```
nix-env -i kubernetes
nix-env -i minikube
minikube start --vm-driver=kvm
```

Output:

```
Starting local Kubernetes v0.0.0-master+c8a201669 cluster...
Starting VM...
E0323 19:39:33.863790   21489 start.go:159] Error starting host: Error getting state for host: sudo: /bin/bash: command not found
: exit status 1.

 Retrying.
E0323 19:39:33.863866   21489 start.go:165] Error starting host:  Error getting state for host: sudo: /bin/bash: command not found
: exit status 1
================================================================================
An error has occurred. Would you like to opt in to sending anonymized crash
information to minikube to help prevent future errors?
To opt out of these messages, run the command:
	minikube config set WantReportErrorPrompt false
================================================================================
Please enter your response [Y/n]: 
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.03pre131513.b828d00ffda (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(shosti): `""`
 - channels(root): `"nixos-18.03pre131513.b828d00ffda"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37721
