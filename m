From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor never finishes bootstrapping
Date: Tue, 15 Oct 2019 08:23:31 +0000
Message-ID: <71169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71169
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since recently, the Tor service is stuck indefinitely at 0% bootstrapped.

**To Reproduce**
Steps to reproduce the behavior:
1. Build and switch to [this configuration](https://gitlab.com/victor-engmark/root/blob/ec6fba14a37a5cef242d1aec9b9a0e2c6b1cf6bc/configuration.nix)

**Expected behavior**
Tor should bootstrap successfully as before.

**Additional context**
The [relevant lines](https://serverfault.com/a/974304/11292) in the journal:

```text
$ journalctl --output=cat _SYSTEMD_INVOCATION_ID=`systemctl show -p InvocationID --value tor`
Oct 15 21:07:55.327 [notice] Tor 0.4.1.6 running on Linux with Libevent 2.1.11-stable, OpenSSL 1.1.1d, Zlib 1.2.11, Liblzma 5.2.4, and Libzstd 1.4.3.
Oct 15 21:07:55.327 [notice] Tor can't help you if you use it wrong! Learn how to be safe at https://www.torproject.org/download/download#warning
Oct 15 21:07:55.327 [notice] Read configuration file "/nix/store/xj89qii599nyaxw12i94pj1znimn442j-torrc".
Configuration was valid
Oct 15 21:07:55.463 [notice] Tor 0.4.1.6 running on Linux with Libevent 2.1.11-stable, OpenSSL 1.1.1d, Zlib 1.2.11, Liblzma 5.2.4, and Libzstd 1.4.3.
Oct 15 21:07:55.463 [notice] Tor can't help you if you use it wrong! Learn how to be safe at https://www.torproject.org/download/download#warning
Oct 15 21:07:55.463 [notice] Read configuration file "/nix/store/xj89qii599nyaxw12i94pj1znimn442j-torrc".
Oct 15 21:07:55.472 [notice] Opening Socks listener on 127.0.0.1:9050
Oct 15 21:07:55.472 [notice] Opened Socks listener on 127.0.0.1:9050
Oct 15 21:07:55.472 [notice] Opening Socks listener on 127.0.0.1:9063
Oct 15 21:07:55.472 [notice] Opened Socks listener on 127.0.0.1:9063
Oct 15 21:07:55.000 [notice] Parsing GEOIP IPv4 file /nix/store/hf7r85nhaq8h0kxq9r7qd6y41a344c0n-tor-0.4.1.6-geoip/share/tor/geoip.
Oct 15 21:07:55.000 [notice] Parsing GEOIP IPv6 file /nix/store/hf7r85nhaq8h0kxq9r7qd6y41a344c0n-tor-0.4.1.6-geoip/share/tor/geoip6.
Oct 15 21:07:55.000 [notice] Bootstrapped 0% (starting): Starting
Oct 15 21:07:55.000 [notice] Starting with guard context "default"
```

[The last time this happened it worked again after a reboot](https://discourse.nixos.org/t/tor-service-is-stuck-at-0/4176), but this is no longer the case.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(username): `""`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603, nixos-unstable-20.03pre198214.4cd2cb43fb3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

and

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 20.03pre196586.b943338ea58 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(username): `""`
 - channels(root): `"nixos-20.03pre196586.b943338ea58"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - services.tor.enable
  - services.tor.client.enable
# a list of nixos modules affected by the problem
module: tor-browser-bundle-bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71169
