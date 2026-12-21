From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.6.23 -> 2.6.24
Date: Mon, 21 Dec 2026 02:05:32 +0000
Message-ID: <605239.c7899241513@nixpkgs.nixlore.dev>
In-Reply-To: <605239@nixpkgs.nixlore.dev>
References: <605239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605239#issuecomment-7899241513
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221020532.xR-Y0wbmGlI-KKExAqJR_oUtjbTvtCEoUrugWwfWaCc@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605239`
Commit: `484bd16e0975506b9d298cf20d19309953350d7d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- kdePackages.plasma-mobile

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

kdePackages.plasma-mobile
<pre>      You can qualify the access with its id to avoid this warning.

Suggested change:
-                        + (KScreenOSDUtil.outputs &gt; 1 ? &quot;true&quot; : (component.initialConvergenceMode ? &quot;TRUE&quot; : &quot;FALSE&quot;)));
                                                                   ^^^^^^^^^^
Warning: /nix/store/s8065yl07id88fs3pm3266k6cgf4bb8f-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:28:61: Unqualified access [unqualified]
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : initialConvergenceMode;
                                                            ^^^^^^^^^^^^^^
Warning: /nix/store/s8065yl07id88fs3pm3266k6cgf4bb8f-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:28:97: Unqualified access [unqualified]
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : initialConvergenceMode;
                                                                                                ^^^^^^^^^^^^^^^^^^^^^^
Info: initialConvergenceMode is a member of a parent element.
      You can qualify the access with its id to avoid this warning.

Suggested change:
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : component.initialConvergenceMode;
                                                                                                ^^^^^^^^^^
Warning: /nix/store/s8065yl07id88fs3pm3266k6cgf4bb8f-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:33:13: Unqualified access [unqualified]
        if (KScreenOSDUtil.outputs &lt; 2) {
            ^^^^^^^^^^^^^^</pre>

kdePackages.plasma-mobile is currently not building https://hydra.nixos.org/build/357841763
