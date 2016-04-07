From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: kernel config for extended BPF support
Date: Thu, 07 Apr 2016 07:23:51 +0000
Message-ID: <14509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14509
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable BPF_SYSCALL and BPF_EVENTS
- Build modules for NET_CLS_BPF and NET_ACT_BPF

With these config options we can leverage the full potential of BPF for tracing and instrumenting Linux systems, for example using libraries/tools like those provided by the [bcc](https://iovisor.github.io/bcc/) project.

Notes:
- These options should actually be OK from 4.2, but since default is now 4.4 I chose to start there
- This PR will make usage of bcc as implemented in https://github.com/NixOS/nixpkgs/pull/14479 simpler as users won't need to compile a custom kernel

cc @shlevy @edolstra @nathan7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14509
base-commit: c0a5872c2c771f9e88ca198ea625c1f1be840da2
