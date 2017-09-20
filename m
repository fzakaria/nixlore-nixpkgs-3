From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/krb5: krb5 and services.kerberos_server are at odds with each other
Date: Wed, 20 Sep 2017 23:48:45 +0000
Message-ID: <29623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29623
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Setting `krb5.enable` puts `pkgs.krb5Full` into `environment.systemPackages`, and setting `services.kerberos_server.enable = true` puts `pkgs.heimdalFull` into `environment.systemPackages`.  I don't know if they can cooperate at all, but in my experience so far this is a bit of a mess because their tools (`ktutil` and friends) are not able to use binary keytabs created using different Kerberos implementations.

I can see what is going on and why `nfs-utils` can't use my keytab file but I don't think it's intuitive for people just trying to set up a Kerberos server and client using NixOS.

At the very least, the implementation used by the `krb5` module should be configurable.

Right now it's not enough to just add an option for it because there are some configuration keys that are not valid for Heimdal and probably vice versa:

```
eqyiel@ayanami ~ % /nix/store/bhv8mw2ivda5b7ihvbcamfv87i388nna-heimdal-7.4.0/bin/verify_krb5_conf --warn-mit-syntax
verify_krb5_conf: krb5_config_parse_file: open /home/eqyiel/.krb5/config: No such file or directory
verify_krb5_conf: /libdefaults/krb4_config: unknown entry
verify_krb5_conf: /libdefaults/krb4_realms: unknown entry
verify_krb5_conf: /libdefaults/ccache_type: unknown entry
verify_krb5_conf: /realms/HOSHIJIRO.MAHER.FYI/kdc: Name or service not known (hoshijiro.lan)
verify_krb5_conf: /realms/HOSHIJIRO.MAHER.FYI/admin_server: Name or service not known (hoshijiro.lan)
verify_krb5_conf: /realms/MEDIA-LAB.MIT.EDU/kdc: Name or service not known (kerberos.media.mit.edu)
verify_krb5_conf: /realms/MEDIA-LAB.MIT.EDU/admin_server: Name or service not known (kerberos.media.mit.edu)
verify_krb5_conf: /realms/MOOF.MIT.EDU/kdc: Name or service not known (three-headed-dogcow.mit.edu)
verify_krb5_conf: /realms/MOOF.MIT.EDU/kdc: Name or service not known (three-headed-dogcow-1.mit.edu)
verify_krb5_conf: /realms/MOOF.MIT.EDU/admin_server: Name or service not known (three-headed-dogcow.mit.edu)
verify_krb5_conf: /realms/GNU.ORG/kdc: Name or service not known (kerberos.gnu.org)
verify_krb5_conf: /realms/GNU.ORG/kdc: Name or service not known (kerberos-2.gnu.org)
verify_krb5_conf: /realms/GNU.ORG/kdc: Name or service not known (kerberos-3.gnu.org)
verify_krb5_conf: /realms/GNU.ORG/admin_server: Name or service not known (kerberos.gnu.org)
verify_krb5_conf: /realms/GRATUITOUS.ORG/kdc: Name or service not known (kerberos.gratuitous.org)
verify_krb5_conf: /realms/GRATUITOUS.ORG/admin_server: Name or service not known (kerberos.gratuitous.org)
verify_krb5_conf: /realms/DOOMCOM.ORG/kdc: Name or service not known (kerberos.doomcom.org)
verify_krb5_conf: /realms/DOOMCOM.ORG/admin_server: Name or service not known (kerberos.doomcom.org)
verify_krb5_conf: /realms/ANDREW.CMU.EDU/kdc: Name or service not known (vice12.fs.andrew.cmu.edu)
verify_krb5_conf: /realms/DEMENTIA.ORG/kdc: Name or service not known (kerberos.dementia.org)
verify_krb5_conf: /realms/DEMENTIA.ORG/kdc: Name or service not known (kerberos2.dementia.org)
verify_krb5_conf: /realms/DEMENTIA.ORG/admin_server: Name or service not known (kerberos.dementia.org)
verify_krb5_conf: /logging/krb4_convert: unknown log type: "true"
verify_krb5_conf: /logging/krb4_get_tickets: unknown log type: "false"
verify_krb5_conf: /appdefaults/pam/debug: unknown or wrong type
verify_krb5_conf: /appdefaults/pam/max_timeout: unknown or wrong type
verify_krb5_conf: /appdefaults/pam/timeout_shift: unknown or wrong type
verify_krb5_conf: /appdefaults/pam/initial_timeout: unknown or wrong type
``` 

(Also what's the deal with the `krb5` module?  Is this how services used to be specified in NixOS?   Why not `services.krb5`?)

### Steps to reproduce


On the client:
```
krb5 = {
  enable = true;
  defaultRealm = "SERVER.LAN"
  domainRealm = "SERVER.LAN;
  kdc = "server.lan";
  kerberosAdminServer = "server.lan";
};

networking.extraHosts = ''
   xxx.xxx.xxx.xxx server.lan
   127.0.0.1       client.lan
'';
```

On the server:
```
krb5 = {
  enable = true;
  defaultRealm = "SERVER.LAN"
  domainRealm = "SERVER.LAN;
  kdc = "server.lan";
  kerberosAdminServer = "server.lan";
};

networking.extraHosts = ''
   xxx.xxx.xxx.xxx client.lan
   127.0.0.1       server.lan
'';

services.kerberos_server.enable = true;
```

Observe that:
- keytab files created with the server can't be read by the client
- kerberised NFS (and probably other services) won't work (`ERROR: gssd_refresh_krb5_machine_credential: no usable keytab entry found in keytab /etc/krb5.keytab for connection with host`)

## Technical details

* System: 18.03pre-git (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 17.03.1517.849b5a5193
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29623
