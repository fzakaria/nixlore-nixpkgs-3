From: "cfricke" <cfricke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: irssi-0.8.19 SASL auth unable to locate certificate
Date: Fri, 01 Jul 2016 16:22:41 +0000
Message-ID: <16651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16651
X-GitHub-Login: cfricke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using the new irssi built-in SASL auth, the process is unable to get local issuer certificate. Weechat on the other hand has no issues. I assume this is due to a missing dependency: gnutls
### Steps to reproduce
1. Install irssi
2. Add server and credentials:
```
/network add -sasl_username <name> -sasl_password <password> -sasl_mechanism PLAIN freenode
/server add -auto -net freenode -ssl -ssl_verify chat.freenode.net 6697
```
1. Connect `/connect freenode`

The above steps should yield:
```
12:11 Irssi: Looking up chat.freenode.net
12:11 Irssi: Connecting to chat.freenode.net [195.154.200.232] port 6697
12:11 Irssi: warning Could not verify SSL servers certificate: unable to get local issuer certificate
12:11 Irssi: warning   Subject : /OU=Domain Control Validated/OU=Gandi Standard Wildcard
          SSL/CN=*.freenode.net
12:11 Irssi: warning   Issuer  : /C=FR/ST=Paris/L=Paris/O=Gandi/CN=Gandi Standard SSL CA 2
12:11 Irssi: warning   MD5 Fingerprint : 6B:14:EE:CE:67:26:19:3C:81:48:B7:73:E9:43:3F:79
12:11 Irssi: Connection lost to chat.freenode.net
```
## Technical details
- System: 16.09pre85639.453086a (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre85639.453086a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16651
