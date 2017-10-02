From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ldap doesn't respect ca-bundle for TLS verification
Date: Mon, 02 Oct 2017 03:50:44 +0000
Message-ID: <30013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30013
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've been trying to get a golang app to work that uses LDAP. The root CA is `/C=US/O=GeoTrust Inc./CN=GeoTrust Global CA` which is already in `/etc/ssl/certs/ca-bundle.crt`. If i skip verification the app works.

To debug further, I did `nix-shell -p openldap` and ran `ldapsearch -x -W -H 'ldaps://myldap.example.com' -D "CN=bind_user,O=org,C=foo" -d5` This command works fine on a number of CentOS and Debian systems. On NixOS though, it throws the error `TLS trace: SSL3 alert write:fatal:unknown CA`

If I run `openssl s_client -connect myldap.example.com:636` I get `Verify return code: 0 (ok)`

Is there something I'm doing wrong or is this a bug?

### Steps to reproduce

1) Setup LDAP servers with valid certificate
2) run `ldapsearch -x -W -H 'ldaps://myldap.example.com' -D "CN=bind_user,O=org,C=foo" -d5`


## Technical details

* System: 17.09.1451.d950babd0e (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1451.d950babd0e"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30013
