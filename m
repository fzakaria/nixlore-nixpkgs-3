From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubernetes: failed pulling image "pause", pull access denied; results in failed to create pod sandbox
Date: Tue, 01 May 2018 21:23:10 +0000
Message-ID: <39833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39833
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
May 01 17:18:11 rem kubelet[15142]: E0501 17:18:11.218757   15142 kuberuntime_sandbox.go:54] CreatePodSandbox for pod "nfs-provisioner-nfs-server-provisione
r-0_kube-system(fa317e4b-4d83-11e8-9865-ee4900000000)" failed: rpc error: code = Unknown desc = failed pulling image "pause": Error response from daemon: pu
ll access denied for pause, repository does not exist or may require 'docker login'                                                                         
May 01 17:18:11 rem kubelet[15142]: E0501 17:18:11.218773   15142 kuberuntime_manager.go:647] createPodSandbox for pod "nfs-provisioner-nfs-server-provision
er-0_kube-system(fa317e4b-4d83-11e8-9865-ee4900000000)" failed: rpc error: code = Unknown desc = failed pulling image "pause": Error response from daemon: p
ull access denied for pause, repository does not exist or may require 'docker login'                                                                        
May 01 17:18:11 rem kubelet[15142]: E0501 17:18:11.218840   15142 pod_workers.go:186] Error syncing pod fa317e4b-4d83-11e8-9865-ee4900000000 ("nfs-provision
er-nfs-server-provisioner-0_kube-system(fa317e4b-4d83-11e8-9865-ee4900000000)"), skipping: failed to "CreatePodSandbox" for "nfs-provisioner-nfs-server-prov
isioner-0_kube-system(fa317e4b-4d83-11e8-9865-ee4900000000)" with CreatePodSandboxError: "CreatePodSandbox for pod \"nfs-provisioner-nfs-server-provisioner-
0_kube-system(fa317e4b-4d83-11e8-9865-ee4900000000)\" failed: rpc error: code = Unknown desc = failed pulling image \"pause\": Error response from daemon: p
ull access denied for pause, repository does not exist or may require 'docker login'"
```

It appears that Kubernetes' internal pause container gets garbage collected somehow, resulting in Kubernetes trying to repull it and failing. Mentioned at irc on https://matrix.to/#/!AinLFXQRxTuqNpXyXk:matrix.org/$1523628577186240oduQY:matrix.org.

### Steps to reproduce

I believe it occurred because my node hit disk pressure, resulting in kubelet auto-pruning all unused docker images (which probably included this one).

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.09.git.748c30f (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39833
