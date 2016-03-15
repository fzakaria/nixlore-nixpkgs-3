From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to make services wait on network to be up? (and other sequencing problems)
Date: Tue, 15 Mar 2016 20:51:46 +0000
Message-ID: <13944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13944
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to create a nixops example that demonstrates deploying Kubernetes to a cloud provider. (namely to Azure via the new backend being added).

I have it nearly working now (nearly, due to what looks like a docker 1.10 bug), but I've had to do a lot of hacking. I've created this snippet: `routewait = ''while true; do i=\"$(${pkgs.iproute}/sbin/ip route show default)\" ; if [[ ! -z \"$i\" ]]; then break; ${pkgs.coreutils}/bin/sleep 1; fi; done;'';` and I inject it as an `ExecStartPre` for the systemd units for `docker`, `kube-apiserver`, `flannel`, and others. This because the existing targets/services related to the network don't seem to work in NixOS.

Not only that, but I simply can't seem to get `docker` to actually wait for `flannel` to come up, so I've had to do even more weird things so that `docker` doesn't fail after too many restarts, while `flannel` waits for the network to be up. (I've had to do similar things with `flannel` and `etcd`). This is despite having flannel configured with `wantedBy = [ "multi-user.target" "docker.target" ]` and `requiredBy = [ "docker.target" ]` which in my mind should cause `docker` to wait on `flannel`.

(For context, I also disabled socket activation for docker. That's a cheat and I need docker up asap)
1. Is there a way to make `network.target` or better, `network-interfaces.target`/`network-setup.service` to work properly? IE: wait for the network to be fully setup?
2. Am I using systemd wrong, or why does my `flannel` service not cause the `docker` service to wait.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13944
