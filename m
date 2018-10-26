From: "naominitel" <naominitel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PAM-LDAP login does not permit `passwd`
Date: Fri, 26 Oct 2018 15:36:04 +0000
Message-ID: <49161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49161
X-GitHub-Login: naominitel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set-up a machine with PAM login against an LDAP server. Authentication by SSH works as expected : 

```
            users.ldap = {
                enable = true;
                daemon.enable = true;

                server = "...";
                base = "...";

                daemon.extraConfig = ''
                    tls_cacert  /ldap/cacert.pem
                '';
            };
```

However a user trying to change their own password with `passwd` will get the following error:

```
passwd: User not known to the underlying authentication module
passwd: password unchanged
```

The generated `/etc/pam.d/passwd` which handles PAM options for the `passwd` tool contains the following options:

```
password requisite pam_unix.so nullok sha512
password sufficient /nix/store/snfwsiqw20bmj80bif26fjpk2rzs878p-nss-pam-ldapd-0.9.7/lib/security/pam_ldap.so
```

The `requisite pam_unix` module in the `password` section seems to be blocking the whole chain since the user does not exist in the standard `/etc/passwd` file and prevents to use the following LDAP line.

It seems to be coming from that file:

https://github.com/NixOS/nixpkgs/blob/4c5b6d6e53556bb98e243e3c8bbda419a9863a96/nixos/modules/security/pam.nix#L341

I'm no expert in PAM and I'm not sure what the proper fix would be (turning the `requisite` into a `sufficient` or changing the order?) but the actual configuration sounds just wrong, the LDAP pass will only be attempted if the `pam_unix` pass succeeds firsts. This makes little sense.

See: https://wiki.archlinux.org/index.php/LDAP_authentication#PAM_Configuration

Edit: As a temporary workaround, I manually edited the `/etc/pam.d/passwd` file to comment out the `requisite pam_unix.so` line I was able to change my LDAP password as expected. This is a bad fix though since it will be overwritten at every `nixos-rebuild`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49161
