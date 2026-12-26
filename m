From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] openvpn: 2.6.23 -> 2.6.24
Date: Sat, 26 Dec 2026 11:05:57 +0000
Message-ID: <607519.r6514017794@nixpkgs.nixlore.dev>
In-Reply-To: <607519@nixpkgs.nixlore.dev>
References: <607519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607519#pullrequestreview-6514017794
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.
Only failure is connman which has been failing for a long time.
Built openvpn.tests seperately as well.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607519 --tests`
Commit: `a96aad1450400c9da876114ce3a4bf5f5fed124a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- connman.tests.connman (connmanFull.tests.connman)

  ✅ 1 test built:

- eddie.tests.version

  ✅ 21 packages built:

- CuboCore.coretoppings
- amnezia-vpn
- calyx-vpn
- connman
- connman-gtk
- connmanFull
- connman_dmenu
- crowbar
- eddie
- htb-toolkit
- ivpn-service
- ivpn-ui
- kdePackages.plasma-mobile
- kdePackages.plasma-nm
- kdePackages.plasma-setup
- namespaced-openvpn
- networkmanager-openvpn
- openvpn
- openvpn-auth-ldap
- pritunl-client
- riseup-vpn

---

connman.tests.connman
<pre>client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
!!! Test &quot;Can set up a wireless access point&quot; failed with error: &quot;action timed out after 900.33 seconds (timeout=900)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 18, in &lt;module&gt;
!!!     client.wait_until_succeeds(&quot;iw wlan0 info | grep -q nixos-test&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.33 seconds (timeout=900)
cleanup
kill QemuMachine (pid 14)
client # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/bin/python3.13)
kill QemuMachine (pid 15)
router # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/bin/python3.13)
(finished: cleanup, in 0.37 seconds)</pre>

Reviewed-by: bloominstrong <bloominstrong@users.noreply.github.com>
