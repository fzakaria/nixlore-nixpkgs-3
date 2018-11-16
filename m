From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubelet service doesn't start on a system with swap
Date: Fri, 16 Nov 2018 02:00:06 +0000
Message-ID: <50443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50443
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

```
  # machine with swapDevices

  # kubernetes default config
  services = {
    kubernetes = {
      roles = ["master" "node"];
    };
  };
```

```bash
 sudo journalctl -u kubelet.service | grep "failed to run"

Nov 15 20:10:05 nixos kubelet[1391]: F1115 20:10:05.994998    1391 server.go:262] failed to run Kubelet: Running with swap on is not supported, please disable swap! or set --fail-swap-on flag to false. /proc/swaps contained: [Filename                                Type                Size        Used        Priority /dev/sda2                               partition        8388604        0        -2]
```

More details: https://github.com/kubernetes/kubeadm/issues/610

Workaround: Disable swap: `sudo swapoff -a` & Restart service: `sudo systemctl restart kubelet.service`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50443
