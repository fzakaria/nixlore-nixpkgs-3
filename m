From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme/lego causes account rate limits
Date: Thu, 23 Apr 2020 13:06:55 +0000
Message-ID: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When upgrading to 20.03, the change from simp_le to lego causes
- all certificates to be re-created (which is not nice, since the old certificates would still work)
- if more than 10 certificates are used on a server, some certificates cannot re-created, because lego creates a new account per certificate an so runs into the account rate limit (max. 10 accounts in 3h per IP) -- and so the site-encryption breaks for servers with > 10 certificates.

According to #85152 this should be fixed -- but it isn't.

**To Reproduce**
Steps to reproduce the behavior:
1. Use a server with e.g. NixOS 19.09 and > 10 certificates.
2. Upgrade to 20.03
3. The upgrade will result in failing acme-services.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.114, NixOS, 20.03.1445.95b9c99f6d0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1445.95b9c99f6d0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85861
