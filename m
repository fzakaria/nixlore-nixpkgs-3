From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Fri, 06 Jul 2018 07:41:41 +0000
Message-ID: <43087.c402954166@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-402954166
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did give this a try. I'm still not quite sure if everything is correctly, though:

After cherry-picking and rebuilding my user profile (with the newer `nm-applet`, but still old network-manager), then spinning up a `openonnect` connection via this `nm-applet`, I was greeted with the a login window I normally didn't see (previously, nm-applet just segfaulted, so an improvement ;-)).
It did ask me for credentials, then for a keyring password. I do have `seahorse` in my path, so I peeked into it and credentials appear to have landed in the gnome keyring, but `network-manager` still complained:
```
<error> [1530861861.2655] vpn-connection[0x2962350,d1c0d453-aef5-40ab-9bd1-22d436cb35e4,"olathoe",0]: final secrets request failed to provide sufficient secrets
```
After rebuilding the system itself too, and restarting network-manager and `nm-applet`, I can't initiate any VPN connection through `nm-applet`:
```
.nm-applet-wrap[2733]: VPN Connection activation failed: (org.freedesktop.NetworkManager.UnknownDevice) Cannot specify device when activating VPN.
```
This now happens with other VPN flavours that previously worked (vpnc for example).

Initiating the `vpnc` connection from the commandline via `nmcli` still works, when initiating the `openconnect` connection, I get the same login dialog as with the half-upgraded system described above, with the same error message "final secrets request failed to provide sufficient secrets".
