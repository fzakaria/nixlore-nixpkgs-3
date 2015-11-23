From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix method for dynamic resource allocation (CPU cores, PCI devices)?
Date: Mon, 23 Nov 2015 05:07:53 +0000
Message-ID: <11217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11217
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wondering whether Nix could solve a long standing resource sharing problem for us...

We develop networking applications on shared servers running NixOS. These applications require dedicated hardware resources: CPU cores and PCI network devices. Each server has a number of these resources and the problem is how to share these between multiple users who are running tests (either interactively or in the background e.g. CI).

For example a server may have 24 CPU cores and 20 PCI devices. Several people may want to run tests on this machine and each test will need a specific amount of resources e.g. two CPU cores and two PCI devices to run a load generator + simple application. To a first approximation it doesn't matter which cores or PCI devices are used except that two tests must not both use the same ones at the same time.

I feel like we need some mechanism resembling a DHCP lease where I could say "Please give me four cores and two PCI devices" and it will say "okay, you have CPU cores 2,3,4,5 and PCI devices 01:00.0 and 01:00.1 for the next 12 hours or until your process terminates."

Is this a problem we could solve neatly with Nix?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11217
