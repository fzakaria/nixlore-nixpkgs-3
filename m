From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvpn/networkmanager: dbus message rejected errors on connect
Date: Mon, 10 Apr 2017 21:29:47 +0000
Message-ID: <24806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24806
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to set up an OpenVPN connection using the NetworkManager gui (in plasma5, but in theory it should be the same as in gnome, right?), and connections are failing immediately after a successful connection with the following error messages in syslog:

```
dbus[2381]: [system] Rejected send message, 1 matched rules; type="method_call", sender=":1.129" (uid=217 pid=22761 comm="/nix/store/57gfjpm4mb689p0ih6jv90l3rnjclhna-Networ") interface="org.freedesktop.NetworkManager.VPN.Plugin" member="SetConfig" error name="(unset)" requested_reply="0" destination=":1.124" (uid=0 pid=22461 comm="/nix/store/57gfjpm4mb689p0ih6jv90l3rnjclhna-Networ")
dbus[2381]: [system] Rejected send message, 1 matched rules; type="method_call", sender=":1.129" (uid=217 pid=22761 comm="/nix/store/57gfjpm4mb689p0ih6jv90l3rnjclhna-Networ") interface="org.freedesktop.NetworkManager.VPN.Plugin" member="SetIp4Config" error name="(unset)" requested_reply="0" destination=":1.124" (uid=0 pid=22461 comm="/nix/store/57gfjpm4mb689p0ih6jv90l3rnjclhna-Networ")
dbus[2381]: [system] Rejected send message, 1 matched rules; type="method_call", sender=":1.129" (uid=217 pid=22761 comm="/nix/store/57gfjpm4mb689p0ih6jv90l3rnjclhna-Networ") interface="org.freedesktop.NetworkManager.VPN.Plugin" member="SetIp6Config" error name="(unset)" requested_reply="0" destination=":1.124" (uid=0 pid=22461 comm="/nix/store/57gfjpm4mb689p0ih6jv90l3rnjclhna-Networ")
nm-openvpn[22464]: Initialization Sequence Completed
nm-openvpn[22464]: Connection reset, restarting [0]
```

Then the connection starts again and it repeats forever.

## Technical details

* System: 17.03 at 12a39478fd79ee514a76e593f40345f319d9f5a1
* Nix version: 1.11.8
* Nixpkgs version: 17.03pre 12a39478fd79ee514a76e593f40345f319d9f5a1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24806
