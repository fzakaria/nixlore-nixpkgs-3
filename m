From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] containers: hostbridge and IPv6
Date: Fri, 18 Mar 2016 14:55:19 +0000
Message-ID: <14018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14018
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patches achieve two things that extend containers to make them more usable (at least for me):
- Add IPv6 addresses for containers
  With this the containers can get one IPv6 address in addition to the ipv4 address. Or only an ipv6 address;-)
- Put the host-side of the veth-pair into an existing bridge
  Its also now possible to define the host-side bridge the containers interface should be placed in. Then only the container-side of the addresses is needed.
###### More

superseedes #12736 

cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14018
base-commit: e6ccb6aa2ede00fb36a9bdc5c15e9fc3c46e307d
