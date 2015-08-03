From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS/NixOps best practices for small lab?
Date: Mon, 03 Aug 2015 10:58:50 +0000
Message-ID: <9099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9099
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like some workflow tips for how to manage a small computer lab with NixOS (and potentially NixOps). The lab is less than 10 machines and has no dedicated system administrator. Ideally each machine could be managed independently by different people but they could also be synchronized.

Currently I have installed NixOS on two hosts and put their configurations in a Github [repo](https://github.com/SnabbCo/snabblab-nixos). This is already a humongous improvement from the original imperatively operated Ubuntu installations. However, I am sure there is room for improvement.

Problems I see now:
1. NixOS version is not being tracked by Git. Rather it is determined by running `nix-channel` commands on the hosts. This means that from a network-wide perspective each machine is being managed imperatively rather than declaratively from the Git repository. How should I solve this? (Is NixOps the solution?)
2. The current state of the machine with respect to the Git repository is not clear. How do I know what is _really_ running? One idea I have is to give each machine its own branch and have it always push its current running configuration there. This would then be manually reconciled with the master branch when machines should be brought closer into sync. This may be insanely over-complicated. The problem I want to avoid is losing changes when reinstalling a server from the master Git repo.

Generally I suppose that what I want to know is how other people would approach these problem and where I could find example configurations for reference. Also: is this a use case for NixOps or not? I am not sure because the collection of servers I am running is static and I am not dynamically provisioning new ones.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9099
