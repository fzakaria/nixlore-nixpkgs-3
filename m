From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: NixOS for an OpenStack CI?
Date: Wed, 07 Oct 2015 11:10:44 +0000
Message-ID: <10268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10268
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy!

We are considering using NixOS as the basis for a Continuous Integration system for an open source project called [Snabb NFV](http://snabb.co/nfv.html). This would run multiple tests and the most complex one is to setup and test a basic single-node OpenStack environment including Nova (w/ Libvirt+QEMU) and Neutron (w/ MySQL database). We need to be able to easily test with different versions/patches of each software component including bootstrapping VM images with specific kernels and awkward-to-compile software (e.g. Intel DPDK that depends on host kernel and CPU at build time).

We are new to NixOS and we would probably need some help to get us moving in the right direction and to have this up and running in a reasonable timeframe (1-2 months).

The main alternative that I see is to run [devstack](http://docs.openstack.org/developer/devstack/) inside a Docker container. On the positive side this would reuse a lot of work that other people in the OpenStack community are doing. On the negative side this is really messy and easily veers off into becoming unreproducible over time.

I would really appreciate advice! Large or small effort to run Nova+Neutron as above on NixOS? Could we find somebody available now to help us implement this in such a way that we can understand and maintain it? Am I overlooking some important things?

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10268
