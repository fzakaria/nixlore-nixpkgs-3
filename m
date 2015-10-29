From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'User 'nm-openvpn' not found, check NM_OPENVPN_USER.' on Nixos 15.09
Date: Thu, 29 Oct 2015 07:44:56 +0000
Message-ID: <10689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10689
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting a bug this morning with the network manager openvpn plugin (`nixos.networkmanager_openvpn`):
```
Oct 29 08:36:29 azathoth NetworkManager[11881]: (nm-openvpn-service:20017): nm-openvpn-WARNING **: (nm-openvpn-service.c:1269):nm_openvpn_start_openvpn_binary: runtime check failed: (priv->mgt_path == NULL)
Oct 29 08:36:29 azathoth NetworkManager[11881]: <warn>  VPN connection 'MyVPN' failed to connect interactively: 'User 'nm-openvpn' not found, check NM_OPENVPN_USER.'.
Oct 29 08:36:29 azathoth NetworkManager[11881]: <warn>  error disconnecting VPN: Could not process the request because no VPN connection was active.
```
I found this related bug in the Archlinux bug tracker: https://bugs.archlinux.org/task/46124

Adding the missing group and user manually with groupadd and useradd fixed the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10689
