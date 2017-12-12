From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS AMI doesn't boot on c5.9xlarge instance
Date: Tue, 12 Dec 2017 19:11:51 +0000
Message-ID: <32612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32612
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The NixOS 17.09 AMI fails to become accessible via ssh when booted on a c5.9xlarge instance.  even after several minutes the attempts to connect fail with "Connection refused".


### Steps to reproduce
1. Launch `ami-6f669d15` in `us-east-1` on `c5` hardware
2. Wait a few minutes
3. Attempt to login via `ssh`; note that attempts fail with `Connection refused`. Also notice that nothing is emitted to the system log. Taking a screenshot suggests we at least made it into the kernel as the last message is `Booting the kernel.`


## Technical details

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32612
