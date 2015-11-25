From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krb5.kdc option should accept an array
Date: Wed, 25 Nov 2015 20:32:08 +0000
Message-ID: <11268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11268
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `krb5.kdc` NixOS option should accept an array so that multiple kdc entries can be specified for a realm. The output would look similar to the snippet at http://web.mit.edu/kerberos/krb5-devel/doc/admin/install_kdc.html#krb5-conf : 

```
[realms]
    ATHENA.MIT.EDU = {
        kdc = kerberos.mit.edu
        kdc = kerberos-1.mit.edu
        admin_server = kerberos.mit.edu
    }
```

I believe `krb5.kerberosAdminServer` should also support the same, although I'm not certain of this one. An example of multiple admin_server lines is at: https://help.ubuntu.com/lts/serverguide/kerberos-ldap.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11268
