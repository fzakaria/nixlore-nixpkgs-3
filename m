From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?zerotierone:_can_no_longer_reach_cloud_based_VM_after_19.03?= =?utf-8?q?=E2=86=9219.09_update?=
Date: Fri, 25 Oct 2019 00:12:14 +0000
Message-ID: <71955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71955
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I use zerotier as a "sort of" VPN layer to communicate with my cloud VMs. After updating to 19.09, I'm no longer able to ping the VM via zerotier.

**To Reproduce**
1. Install a VM on Vultr (not sure it would be the same somewhere else)
2. Configure zerotierone on it
3. Set up a zerotier network including another box (not on Vultr)
4. Hosts can no longer ping each other

Reverting to 19.03 fixes the issue.
Reverting _just_ zerotier to the same version as 19.03 *DOES NOT* fix the issue. (The package was updated. The module hasn't changed significantly.).

Maybe some firewall rule or other network setting?

I attempted a git bisect over nixpkgs but the problem seemed to no longer be reproducible when I tried in rapid succession which led me to distrust any information I got out of that bisect and I eventually gave up.

**Expected behavior**
Would expect the pings to get through.

Curious to hear if anyone else is having the issue?

**Additional context**
(My other boxes which aren't cloud based and use NixOS unstable can ping each other just fine).

Ironically the cloud VM is the only box with a public IP in this story so it should have the easiest time opening tunnels

`zerotier-cli listpeers` seems to show the boxes I'm trying to reach, so I'd guess something is going wrong somewhere near the tun/tap level rather than with underlying transport.

**Metadata**
0d79decdb3b was fine
936a53ee699 to at least 8bf142e001b are broken

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71955
