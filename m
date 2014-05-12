From: "darklajid" <darklajid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.samba.defaultShare and services.samba.extraConfig
Date: Mon, 12 May 2014 13:23:05 +0000
Message-ID: <2627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2627
X-GitHub-Login: darklajid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using both options, the latter to restrict samba to some interface(s), leads to a configuration like this:

```
[ global ]
log file = /var/log/samba/log.%m
private dir = /var/samba/private


[default]
path = /home/smbd
read only = no
guest ok = yes


# [global] continuing global section here, section is started by nix to set pids etc

  smb passwd file = /etc/samba/passwd

  # is this useful ?
  domain master = auto

  encrypt passwords = Yes
  client plaintext auth = No

  # yes: if you use this you probably also want to enable syncPasswordsByPam
  # no: You can still use the pam password database. However
  # passwords will be sent plain text on network (discouraged)

  workgroup = Users
  server string = %h
  comment = Samba
  log file = /var/log/samba/log.%m
  log level = 10
  max log size = 50000
  security = user

  client lanman auth = Yes
  dns proxy = no
  invalid users = root
  passdb backend = tdbsam
  passwd program = /usr/bin/passwd %u

  interfaces = 192.168.122.1/255.255.255.0
  bind interfaces only = yes
```

Note the order of the fragments.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2627
