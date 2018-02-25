From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kube-proxy is broken by iptables 1.6.1 -> 1.6.2
Date: Sun, 25 Feb 2018 14:02:12 +0000
Message-ID: <35544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35544
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is mostly a reminder to follow up on what upstream decides to do.

Since iptables 1.6.2, iptables-restore fails instead of ignoring erroneous arguments, specifically `-w5` which kube-proxy has been (erroneously) using instead of `-w 5`. This causes its firewall rules to fail along with k8s networking in general.

https://github.com/kubernetes/kubernetes/issues/58956

### Steps to reproduce
Run eg. the dns.multinode test.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35544
