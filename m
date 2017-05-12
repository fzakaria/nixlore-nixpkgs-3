From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openstack Keystone from Liberty to Ocata
Date: Fri, 12 May 2017 23:00:28 +0000
Message-ID: <25752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25752
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to upgrade Openstack Keystone form Liberty (end of life
since 2016-11-17) to Ocata (latest stable release). I create this
issue to centralize PRs and discussions related to this upgrade.

Keytone Ocata builds successfully and Keystone module tests are passed. I
still have to improve some packages... and submit them. I pushed a
temporary branch in my nixpkgs fork https://github.com/nlewo/nixpkgs/tree/keystone-ocata.

Version of modules are based on https://github.com/openstack/requirements/blob/stable/ocata/upper-constraints.txt.

Some questions/remarks:

- I use pypi2nix to generate nix python packages skeletons. I need a
  feedback for one of them in order to know if the generated format
  is correct (mainly regarding coding style).
  An example is the PR #25751

- A lot of dependencies needs to be updated. This will temporary
  breaks other openstack components (Neutron, Nova,...). Can we
  just mark them as broken?

- I needed to add specific version of already existing packages. In
  particular, the version 2.12.5 of `pythonPackages.requests`. This is
  required by `oslo.policy`: `oslo.policy` requires
  `requests!=2.12.2,!=2.13.0,>=2.10.0`. But to avoid conflict, I also
  add to use this modules version as a dependency of some other
  packages, such as sphinx. I then introduce a new version of
  sphinx. I added the suffix `_openstack-ocata` to all of this kind of
  packages. Is it ok to add these kind of dependencies?

- What about python version? At this moment, I only used python
  2.7. I don't plan to run Keystone with python 3.x so I don't need
  its dependencies to work with python3.x.
  Could I disable them for python3?

- Python package `hacking` needs really strict dependencies. I had
  to add them especially for this package.

- Several checkPhase are disabled because there is still a circular
  import problem that I plan to solve.

I plan to also upgrade Nova, Neutron and Glance to the Ocata release.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25752
