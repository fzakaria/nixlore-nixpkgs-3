From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segfault in sudo or pam_ssh_agent_auth
Date: Tue, 31 Mar 2020 12:12:25 +0000
Message-ID: <83870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83870
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After upgrading to NixOS 20.03, sudo often (but not always) segfaults:
```
$ sudo -i
Segmentation fault
```

From the logs:
```
Mar 31 14:03:40 vyr kernel: sudo[7607]: segfault at 5592619e2000 ip 00007efd01c84685 sp 00007ffedecefd48 error 6 in libcrypto.so.1.1[7efd01adb000+1aa000]
```

Disabling `security.pam.enableSSHAgentAuth` appears to have made this problem to away, so the problem may be in `pam_ssh_agent_auth`.

**Metadata**

NixOS 20.03.20200328.b0c2858

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83870
