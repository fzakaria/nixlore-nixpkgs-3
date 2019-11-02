From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot optain certificates for new domains on Let's encrypt. (ACMEv2 required)
Date: Sat, 02 Nov 2019 12:07:07 +0000
Message-ID: <72571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72571
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Let's encrypt has stopped to allow new accounts to get registered using the ACMEv1 API. Since this month trying to register a domain using NixOS results in:
```
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: HTTP 403
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: Server: nginx
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: Date: Sat, 02 Nov 2019 11:58:23 GMT
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: Content-Type: application/problem+json
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: Content-Length: 280
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: Connection: keep-alive
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: Cache-Control: public, max-age=0, no-cache
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: Replay-Nonce: 0002iSikgf1k2zL9PVwBmTxkZqdhHPkyLb0oo-VpKRSscfw
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: {
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]:   "type": "urn:acme:error:unauthorized",
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]:   "detail": "Account creation on ACMEv1 is disabled. Please upgrade your ACME client to a version that supports ACMEv2 / RFC 8555. See https://community.letsencrypt.org/t/end-of-life-plan-for-acmev1/88430 for details.",
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]:   "status": 403
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: }
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: ACME server returned an error: urn:acme:error:unauthorized :: The client lacks sufficient authorization :: Account creation on ACMEv1 is disabled. Please upgrade your ACME client to a version that supports ACMEv2 / RFC 8555. See https://community.letsencrypt.org/t/end-of-life-plan-for-acmev1/88430 for details.
```
Also systemctl reports an error:
```
systemctl status acme-ldap.amessage.eu.service
● acme-ldap.amessage.eu.service - Renew ACME Certificate for ldap.amessage.eu
   Loaded: loaded (/nix/store/i9l14fhlcf6nbjrvrjrrgyzi5mmg8w9f-unit-acme-ldap.amessage.eu.service/acme-ldap.amessage.eu.service; linked; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sat 2019-11-02 11:58:23 UTC; 5min ago
  Process: 7167 ExecStart=/nix/store/5872m0531qdiz9zxf06q1l4i8l306hxw-simp_le-client-0.9.0/bin/simp_le -v -d ldap.amessage.eu --default_root /var/lib/acme/acme-challenge --valid_min 2592000 --email hostmaster@amessage.eu -f fullchain>
  Process: 7171 ExecStopPost=/nix/store/04yz46rd07klmxqx00bxbxn8dgs6ma2n-acme-post-stop (code=exited, status=0/SUCCESS)
 Main PID: 7167 (code=exited, status=2)
       IP: 6.1K in, 3.6K out
      CPU: 2.502s

Nov 02 11:58:23 lech.amessage.eu simp_le[7167]:   "type": "urn:acme:error:unauthorized",
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]:   "detail": "Account creation on ACMEv1 is disabled. Please upgrade your ACME client to a version that supports ACMEv2 / RFC 8555. See https://community.letsencrypt.org/t/end-of-life-pl>
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]:   "status": 403
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: }
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: ACME server returned an error: urn:acme:error:unauthorized :: The client lacks sufficient authorization :: Account creation on ACMEv1 is disabled. Please upgrade your ACME client to a v>
Nov 02 11:58:23 lech.amessage.eu simp_le[7167]: Debugging tips: -v improves output verbosity. Help is available under --help.
Nov 02 11:58:23 lech.amessage.eu systemd[1]: acme-ldap.amessage.eu.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Nov 02 11:58:23 lech.amessage.eu systemd[1]: acme-ldap.amessage.eu.service: Failed with result 'exit-code'.
Nov 02 11:58:23 lech.amessage.eu systemd[1]: Failed to start Renew ACME Certificate for ldap.amessage.eu.
Nov 02 11:58:23 lech.amessage.eu systemd[1]: acme-ldap.amessage.eu.service: Consumed 2.502s CPU time, received 6.1K IP traffic, sent 3.6K IP traffic.
```
See also: <https://community.letsencrypt.org/t/end-of-life-plan-for-acmev1/88430>

Note: actually it seems new domains should work, only new accounts should be disabled. Anyway I have existing let's encrypt domains on this server already but the NixOS machinery seems to try to use a new account for the new domain.

**To Reproduce**
Add a vhost to nginx for a domain, that hasn't been used with let's encrypt before. Try to optain a certificate for this domain.

**Expected behavior**
New certificate should get issued and activated, instead the services fails and logges the above mentioned message to the log.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.941.27a5ddcf747 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-18.03.133370.263f7b78d6f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
module: [ security.acme ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72571
