From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dovecot requires ssl_dh
Date: Wed, 06 Jun 2018 19:29:44 +0000
Message-ID: <41601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41601
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Dovecot requires ssl_dh

Since version v2.3 dovecot requires ssl_dh parameter to be set, but this is not configurable in the service.

You can see it in the logs:

`Jun 06 22:23:23 domain dovecot[5158]: imap-login: Error: Failed to initialize SSL server context: Couldn't parse DH parameters: error:0906D06C:PEM routines:PEM>`

### Steps to reproduce

~~~
  services.dovecot2 = {                                                                                                                                         
    enable = true;                                                                                                                                              
    mailLocation = "maildir:~/Mail:LAYOUT=fs";                                                                                                                  
    sslServerCert = "/var/lib/acme/domain/fullchain.pem";                                                                                         
    sslServerKey = "/var/lib/acme/domain/key.pem";                                                                                                
  };
~~~

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.47, NixOS, 18.03.132597.9df3c53f38b (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03.132597.9df3c53f38b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41601
