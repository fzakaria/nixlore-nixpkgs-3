From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] openvpn: 2.6.23 -> 2.6.24
Date: Sat, 26 Dec 2026 21:01:30 +0000
Message-ID: <607520.r6517050412@nixpkgs.nixlore.dev>
In-Reply-To: <607520@nixpkgs.nixlore.dev>
References: <607520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607520#pullrequestreview-6517050412
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, build failures are existing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607520 --tests`
Commit: `3759aa816ac9322f89c8bd90e99febeee669af1f`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- connman.tests.connman (connmanFull.tests.connman)
- kdePackages.plasma-mobile

  ✅ 2 tests built:

- eddie.tests.version
- openvpn.tests.initrd-network-openvpn

  ✅ 19 packages built:

- CuboCore.coretoppings
- amnezia-vpn
- calyx-vpn
- connman
- connmanFull
- connman_dmenu
- crowbar
- eddie
- ivpn-service
- ivpn-ui
- kdePackages.plasma-nm
- kdePackages.plasma-setup
- namespaced-openvpn
- networkmanager-openvpn
- nordvpn
- openvpn
- openvpn-auth-ldap
- pritunl-client
- riseup-vpn

---

connman.tests.connman
<pre>client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
[956.87s] !!! Test &quot;Can set up a wireless access point&quot; failed with error: &quot;action timed out after 900.48 seconds (timeout=900.0)&quot;
[956.89s] !!! Traceback (most recent call last):
[956.89s] !!!   File &quot;&lt;string&gt;&quot;, line 18, in &lt;module&gt;
[956.89s] !!!     client.wait_until_succeeds(&quot;iw wlan0 info | grep -q nixos-test&quot;)
[956.89s] !!!
[956.89s] !!! RequestedAssertionFailed: action timed out after 900.48 seconds (timeout=900.0)
[956.89s] cleanup
[956.89s] kill QemuMachine (pid 47)
client # qemu-system-x86_64: terminating on signal 15 from pid 47 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
client # [2026-12-26T13:37:42Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-26T13:37:42Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-26T13:37:42Z INFO  virtiofsd] Client disconnected, shutting down
[956.99s] kill QemuMachine (pid 48)
router # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
router # [2026-12-26T13:37:42Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-12-26T13:37:42Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-12-26T13:37:42Z INFO  virtiofsd] Client disconnected, shutting down
[957.08s] (finished: cleanup, in 0.19 seconds)</pre>

kdePackages.plasma-mobile
<pre>      You can qualify the access with its id to avoid this warning.

Suggested change:
-                        + (KScreenOSDUtil.outputs &gt; 1 ? &quot;true&quot; : (component.initialConvergenceMode ? &quot;TRUE&quot; : &quot;FALSE&quot;)));
                                                                   ^^^^^^^^^^
Warning: /nix/store/18g561fz6z1maki32ff7fvdlam80vqc4-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:28:61: Unqualified access [unqualified]
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : initialConvergenceMode;
                                                            ^^^^^^^^^^^^^^
Warning: /nix/store/18g561fz6z1maki32ff7fvdlam80vqc4-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:28:97: Unqualified access [unqualified]
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : initialConvergenceMode;
                                                                                                ^^^^^^^^^^^^^^^^^^^^^^
Info: initialConvergenceMode is a member of a parent element.
      You can qualify the access with its id to avoid this warning.

Suggested change:
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : component.initialConvergenceMode;
                                                                                                ^^^^^^^^^^
Warning: /nix/store/18g561fz6z1maki32ff7fvdlam80vqc4-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:33:13: Unqualified access [unqualified]
        if (KScreenOSDUtil.outputs &lt; 2) {
            ^^^^^^^^^^^^^^</pre>

Reviewed-by: bloominstrong <bloominstrong@users.noreply.github.com>
