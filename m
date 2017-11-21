From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ntpd 'adjtime failed: Invalid argument'
Date: Tue, 21 Nov 2017 03:21:14 +0000
Message-ID: <31885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31885
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have openntpd configured as
```
services.openntpd = {
    enable = true;
}
```
my clock is off by too much for ntpd to correct
```
nov. 21 19:30:55 jedha systemd[1]: Starting OpenNTP Server...
nov. 21 19:30:55 jedha systemd[1]: Started OpenNTP Server.
nov. 21 19:32:26 jedha ntpd[770]: adjusting local clock by -32394.968842s
nov. 21 19:32:26 jedha ntpd[770]: adjtime failed: Invalid argument
```
so I tried to run `ntpd -s -d` which seems like the standard way to force a clock update                                                                                                                                                 
`/etc/ntpd.conf: No such file or directory`


Looking at the derivation, there seems to be 2 conflicting sysconfdir @wkennington ?
```
  configureFlags = [
    "--with-privsep-path=${privsepPath}"
    "--with-privsep-user=${privsepUser}"
    "--sysconfdir=/etc"
    "--localstatedir=/var"
    "--with-cacert=/etc/ssl/certs/ca-certificates.crt"
  ];
...
  installFlags = [
    "sysconfdir=\${out}/etc"
    "localstatedir=\${TMPDIR}"
  ];
```



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.0, NixOS, 18.03.git.b8f7027 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(teto): `"nixos-unstable-18.03pre120398.aeff3080d0, nixos-17.09.2075.ac35504065"`
 - channels(root): `"nixos-17.09.2075.ac35504065"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31885
