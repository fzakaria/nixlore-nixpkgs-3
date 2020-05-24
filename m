From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postfix: Server certificate is used as client certificate too
Date: Sun, 24 May 2020 21:32:37 +0000
Message-ID: <88817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88817
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The server certificate is also used as client certificate:
```
# grep -r 'smtpd_tls_' /etc/postfix/*
/etc/postfix/main.cf:smtpd_tls_CAfile = 
/etc/postfix/main.cf:smtpd_tls_cert_file = /var/cert/domain.xyz/cert.pem
/etc/postfix/main.cf:smtpd_tls_key_file = /var/cert/domain.xyz/key.pem
...
```

```
# grep -r 'smtp_tls_' /etc/postfix/*
/etc/postfix/main.cf:smtp_tls_CAfile = 
/etc/postfix/main.cf:smtp_tls_cert_file = /var/cert/domain.xyz/cert.pem
/etc/postfix/main.cf:smtp_tls_key_file = /var/cert/domain.xyz/key.pem
...
```

> Do not configure client certificates unless you must present client TLS certificates to one or more servers. Client certificates are not usually needed, and can cause problems in configurations that work well without them.
http://www.postfix.org/postconf.5.html#smtp_tls_cert_file

see https://github.com/NixOS/nixpkgs/blob/e92b11d964d13991f5d62b3affec04c4fb03f110/nixos/modules/services/mail/postfix.nix#L775-L777

Downstream bug: https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/issues/183

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88817
