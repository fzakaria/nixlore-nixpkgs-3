From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Ubuntu Fan patches
Date: Wed, 30 Mar 2016 23:50:16 +0000
Message-ID: <14328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14328
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#9188 needs some follow up now that Canonical has updated their Fan Networking components.

To do:
- [x] Add this to the set of kernel patches: http://kernel.ubuntu.com/git/ubuntu/ubuntu-xenial.git/commit/?id=14aba409d044e3a314c09c650e1c42de699700b8
- [x] Update `fanctl`: https://launchpad.net/ubuntu/+source/ubuntu-fan/0.9.0
- [x] Update `iproute2` patch: https://launchpad.net/ubuntu/xenial/+source/iproute2
- [x] Make sure each kernel patch applies cleanly

Among other things, the latest changes in Ubuntu bring support for using vxlan (in addtion to the existing ipip support). It also appears that they have removed the /8 overlay and /16 underlay restriction (now allowing for arbitrary netmasks) giving a trade-off between larger (or smaller) overlay subnets and fewer (or more) underlay hosts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14328
