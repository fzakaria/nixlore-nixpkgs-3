From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager with L2TP and IPSec VPN is tricky to configure under sway, and sometimes doesn't work
Date: Wed, 17 Jul 2019 02:10:53 +0000
Message-ID: <64965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64965
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Phew, a big title! Trying to write down as much as I can before I forget.

First, the last part:

> and sometimes doesn't work

If `/etc/ipsec.secrets` doesn't exist, `sudo journalctl -f` will show `charon` failing like:

```
charon[16135]: 06[CFG] expanding file expression '/etc/ipsec.secrets' failed
NetworkManager[4497]: parsed ID_PROT response 0 [ KE No NAT-D NAT-D ]
NetworkManager[4497]: no shared key found for 10.5.4.128 - 4.53.22.116
NetworkManager[4497]: generating INFORMATIONAL_V1 request 747574675 [ N(INVAL_KE) ]
``` 

`sudo touch /etc/ipsec.secrets` fixes this problem. 

NixOS should probably create this file. I'm not sure if this file should be writable or not, when it exists, I have only ever seen it contain:

```
include ipsec.d/ipsec.nm-l2tp.secrets
```

I don't know what writes that there.

---

Now for

> NetworkManager with L2TP and IPSec VPN is tricky to configure under sway

`nmtui` can't edit L2TP VPNs, but `nix-shell -p networkmanagerapplet --run nm-connection-editor` (GUI) can, even though nm-applet doesn't work under sway.

---

If you see this in the system logs:

```
NetworkManager[4497]: generating ID_PROT request 0 [ SA V V V V V ]
NetworkManager[4497]: sending packet: from LOCALIP[500] to REMOTEIP[500] (204 bytes)
NetworkManager[4497]: sending retransmit 1 of request message ID 0, seq 1
NetworkManager[4497]: sending packet: from hLOCALIP[500] to REMOTEIP[500] (204 bytes)
NetworkManager[4497]: destroying IKE_SA in state CONNECTING without notification
NetworkManager[4497]: establishing connection 'xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx' failed
ipsec_starter[20328]: child 20329 (charon) has quit (exit code 0)
```

try enabling "legacy proposals" in nm-connection-editor's IPSec Settings and try again.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.16, NixOS, 19.03.git.72d5332 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173068.9ec7625cee5"`
 - channels(grahamc): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64965
