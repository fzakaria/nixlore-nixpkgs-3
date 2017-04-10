From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvpn/networkmanager: OpenVPN cipher lookup failed
Date: Mon, 10 Apr 2017 23:00:39 +0000
Message-ID: <24808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24808
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am unable to configure the Cipher field of an openvpn connection in networkmanager. The dropdown is greyed out, with the text "OpenVPN cipher lookup failed".  This causes problems because OpenVPN defaults to a very weak cipher (BF-CBC) that most modern vpn servers reject.

### Steps to reproduce
On a system with `networking.networkmanager.enable = true` set and plasma5 installed, use `kde5-nm-connection-editor` to create an openvpn connection.  On the VPN tab of the connection editor, click Advanced..., and then click on the Security tab in the Advanced OpenVPN Properties window that pops up.  The top item should read _Cipher:_ and the dropdown will be greyed out with the error message mentioned above.
![screenshot_20170410_185142](https://cloud.githubusercontent.com/assets/1432730/24885989/b48ca0b6-1e1f-11e7-9fa4-5051c136124a.png)

## Technical details

* System: NixOS 17.03 at 12a39478fd79ee514a76e593f40345f319d9f5a1
* Nix version: 1.11.8
* Nixpkgs version: 12a39478fd79ee514a76e593f40345f319d9f5a1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24808
