From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Add the kvm2 driver
Date: Thu, 26 Apr 2018 20:20:14 +0000
Message-ID: <39438.c384776306@nixpkgs.nixlore.dev>
In-Reply-To: <39438@nixpkgs.nixlore.dev>
References: <39438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39438#issuecomment-384776306
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me, but virtual machine provisioning fails:

```
result-bin/bin/minikube start --vm-driver kvm2                                                       1 ↵
Starting local Kubernetes v0.0.0-master+72c6d3d62 cluster...
Starting VM...
Getting VM IP address...
Moving files into cluster...
Downloading kubeadm v0.0.0-master+72c6d3d62
Downloading kubelet v0.0.0-master+72c6d3d62
E0426 19:18:14.660332   19010 start.go:234] Error updating cluster:  downloading binaries: downloading kubelet: Error downloading kubelet v0.0.0-master+72c6d3d62: failed to download: failed to download to temp file: download failed: 1 error(s) occurred:

* received invalid status code: 404 (expected 200)
```

commit-ish `72c6d3d62` from `v0.0.0-master+72c6d3d62` version string corresponds to the `v0.26.0` tag on the minikube repo, but somehow minikube doesn't know its version - I suspect `hack/get_k8s_version.py` not working correctly in our build environment.
