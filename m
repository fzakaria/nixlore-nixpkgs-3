From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: pptp in NetworkManager requires kernel module nf_conntrack_pptp, which is not present by default
Date: Tue, 24 Oct 2017 11:17:18 +0000
Message-ID: <30756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30756
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to use a pptp vpn connection with NetworkManager, establishing the connection fails. The logs in journalctl look like this:
```
oct. 22 10:49:04 xango pptp[3038]: nm-pptp-service-3021 log[ctrlp_rep:pptp_ctrl.c:259]: Sent control packet type is 1 'Start-Control-Connection-Request'
oct. 22 10:49:04 xango pptp[3038]: nm-pptp-service-3021 log[ctrlp_disp:pptp_ctrl.c:781]: Received Start Control Connection Reply
oct. 22 10:49:04 xango pptp[3038]: nm-pptp-service-3021 log[ctrlp_disp:pptp_ctrl.c:815]: Client connection established.
oct. 22 10:49:05 xango pptp[3038]: nm-pptp-service-3021 log[ctrlp_rep:pptp_ctrl.c:259]: Sent control packet type is 7 'Outgoing-Call-Request'
oct. 22 10:49:05 xango pptp[3038]: nm-pptp-service-3021 log[ctrlp_disp:pptp_ctrl.c:900]: Received Outgoing Call Reply.
oct. 22 10:49:05 xango pptp[3038]: nm-pptp-service-3021 log[ctrlp_disp:pptp_ctrl.c:939]: Outgoing call established (call ID 27289, peer's call ID 7505).
…
oct. 22 10:49:35 xango pppd[3025]: LCP: timeout sending Config-Requests
oct. 22 10:49:35 xango NetworkManager[1936]: LCP: timeout sending Config-Requests
oct. 22 10:49:35 xango NetworkManager[1936]: Connection terminated.
oct. 22 10:49:35 xango pppd[3025]: Connection terminated.
oct. 22 10:49:35 xango NetworkManager[1936]: <warn>  [1508662175.0851] vpn-connection[0x27c2540,b3fecaca-c140-48d0-bd50-525beb6ef564,"sharif-guest2",0]: VPN plugin: failed: connect-failed (1)
…
oct. 22 10:49:35 xango pptp[3038]: nm-pptp-service-3021 log[callmgr_main:pptp_callmgr.c:245]: Closing connection (unhandled)
oct. 22 10:49:35 xango NetworkManager[1936]: Terminating on signal 15
oct. 22 10:49:35 xango NetworkManager[1936]: Modem hangup
oct. 22 10:49:35 xango pppd[3025]: Terminating on signal 15
oct. 22 10:49:35 xango pppd[3025]: Modem hangup
oct. 22 10:49:35 xango pppd[3025]: Exit.
oct. 22 10:49:35 xango pptp[3038]: nm-pptp-service-3021 log[ctrlp_rep:pptp_ctrl.c:259]: Sent control packet type is 12 'Call-Clear-Request'
oct. 22 10:49:35 xango pptp[3038]: nm-pptp-service-3021 log[call_callback:pptp_callmgr.c:84]: Closing connection (call state)
```
This is solved by "sudo modprobe nf_conntrack_pptp". I'm not sure whether:

1. nf_conntrack_pptp should be enabled by default,
1. nf_conntrack_pptp can be automatically loaded somehow by NetworkManager, or
1. the need for this module when using pptp should simply be documented in the nixos manual.

### Steps to reproduce

Install nixos with NetworkManager enabled, try to connect to a pptp vpn using NetworkManager, then see above. I created the connection using the NetworkManager applet in plasma/kde.

## Technical details

* System:  18.03pre115166.1b1fc65505
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 18.03pre118381.4068703502
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30756
