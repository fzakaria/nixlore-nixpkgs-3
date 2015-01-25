From: "baccenfutter" <baccenfutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openldap service not starting with extraConfig options
Date: Sun, 25 Jan 2015 20:56:04 +0000
Message-ID: <5960.c71393082@nixpkgs.nixlore.dev>
In-Reply-To: <5960@nixpkgs.nixlore.dev>
References: <5960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5960#issuecomment-71393082
X-GitHub-Login: baccenfutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not working:

```
● openldap.service - LDAP server
   Loaded: loaded (/nix/store/c36x701z167axr3p4v8cqgj0fgcg0gph-unit-openldap.service/openldap.service)
   Active: failed (Result: exit-code) since Sun 2015-01-25 21:49:38 CET; 1min 57s ago
  Process: 3826 ExecStart=/nix/store/zvd9hjw3b4s6y89522czlnhq07xydgby-openldap-2.4.40/libexec/slapd -u openldap -g openldap -d 0 -f /nix/store/hppj54nm26f2q7lv0x1j55k9mm3mfgmn-slapd.conf (code=exited, status=1/FAILURE)
  Process: 3809 ExecStartPre=/nix/store/a2r34lnfz8izdl573yc6gsmc7w7g2w9g-unit-script/bin/openldap-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 3826 (code=exited, status=1/FAILURE)

Jan 25 21:49:38 openmailbox systemd[1]: Started LDAP server.
Jan 25 21:49:38 openmailbox slapd[3826]: @(#) $OpenLDAP: slapd 2.4.40 (Jan 01 1970 00:00:01) $
                                                 @localhost:/tmp/nix-build-openldap-2.4.40.drv-0/openldap-2.4.40/servers/slapd
Jan 25 21:49:38 openmailbox slapd[3826]: /nix/store/hppj54nm26f2q7lv0x1j55k9mm3mfgmn-slapd.conf: line 11: invalid path: No such file or directory
Jan 25 21:49:38 openmailbox slapd[3826]: DIGEST-MD5 common mech free
Jan 25 21:49:38 openmailbox slapd[3826]: slapd stopped.
Jan 25 21:49:38 openmailbox slapd[3826]: connections_destroy: nothing to destroy.
Jan 25 21:49:38 openmailbox systemd[1]: openldap.service: main process exited, code=exited, status=1/FAILURE
Jan 25 21:49:38 openmailbox systemd[1]: Unit openldap.service entered failed state.
Jan 25 21:49:38 openmailbox systemd[1]: openldap.service failed.
```
