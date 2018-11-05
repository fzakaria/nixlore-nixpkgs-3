From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.3p1 -> 6.4.0
Date: Mon, 05 Nov 2018 11:11:17 +0000
Message-ID: <48901.c435838142@nixpkgs.nixlore.dev>
In-Reply-To: <48901@nixpkgs.nixlore.dev>
References: <48901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48901#issuecomment-435838142
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package error worked with pki certificates

```
pki mail.example.com cert "/etc/ssl/private/mail.example.com.crt"
pki mail.example.com key "/etc/ssl/private/mail.example.com.key"
ca mail.example.com cert "/etc/ssl/certs/ca-bundle.crt"

listen on 0.0.0.0 tls pki mail.example.com ca mail.example.com

action "local" mbox
match from local for local action "local"
```
error -
```
smtpd -d -f /etc/smtpd.conf -v

debug: init ssl-tree
info: loading pki information for mail.example.com
debug: init ca-tree
info: loading CA information for mail.example.com
debug: init ssl-tree
info: loading pki keys for mail.example.com
debug: using "fs" queue backend
debug: using "ramqueue" scheduler backend
debug: using "ram" stat backend
info: OpenSMTPD 6.4.0p1 starting
debug: init ssl-tree
info: loading pki information for mail.example.com
debug: init ca-tree
info: loading CA information for mail.example.com
debug: init ssl-tree
info: loading pki keys for mail.example.com
debug: using "fs" queue backend
debug: using "ramqueue" scheduler backend
debug: using "ram" stat backend
setup_peer: klondike -> control[1635] fd=4
setup_peer: klondike -> pony express[1637] fd=5
setup_done: ca[1634] done
debug: init ssl-tree
setup_proc: klondike done
info: loading pki information for mail.example.com
debug: init ca-tree
info: loading CA information for mail.example.com
debug: init ssl-tree
info: loading pki keys for mail.example.com
debug: using "fs" queue backend
debug: init ssl-tree
info: loading pki information for mail.example.com
debug: init ca-tree
info: loading CA information for mail.example.com
debug: init ssl-tree
info: loading pki keys for mail.example.com
debug: using "fs" queue backend
debug: using "ramqueue" scheduler backend
debug: using "ram" stat backend
setup_peer: pony express -> control[1635] fd=4
setup_peer: pony express -> klondike[1634] fd=5
setup_peer: pony express -> lookup[1636] fd=6
setup_peer: pony express -> queue[1638] fd=7
debug: init ssl-tree
info: loading pki information for mail.example.com
debug: init ca-tree
info: loading CA information for mail.example.com
debug: init ssl-tree
info: loading pki keys for mail.example.com
debug: using "fs" queue backend
debug: using "ramqueue" scheduler backend
debug: using "ram" stat backend
setup_peer: scheduler -> control[1635] fd=4
setup_peer: scheduler -> queue[1638] fd=5
debug: using "ramqueue" scheduler backend
debug: using "ram" stat backend
setup_peer: control -> klondike[1634] fd=4
setup_peer: control -> lookup[1636] fd=5
setup_peer: control -> pony express[1637] fd=6
setup_peer: control -> queue[1638] fd=7
setup_peer: control -> scheduler[1639] fd=8
setup_done: control[1635] done
setup_proc: control done
debug: init ssl-tree
info: loading pki information for mail.example.com
debug: init ca-tree
info: loading CA information for mail.example.com
debug: init ssl-tree
info: loading pki keys for mail.example.com
debug: using "fs" queue backend
debug: using "ramqueue" scheduler backend
debug: using "ram" stat backend
setup_peer: queue -> control[1635] fd=4
setup_peer: queue -> pony express[1637] fd=5
setup_peer: queue -> lookup[1636] fd=6
setup_peer: queue -> scheduler[1639] fd=7
debug: init ssl-tree
info: loading pki information for mail.example.com
debug: init ca-tree
info: loading CA information for mail.example.com
debug: init ssl-tree
info: loading pki keys for mail.example.com
debug: using "fs" queue backend
debug: using "ramqueue" scheduler backend
debug: using "ram" stat backend
setup_peer: lookup -> control[1635] fd=4
setup_peer: lookup -> pony express[1637] fd=5
setup_peer: lookup -> queue[1638] fd=6
setup_done: lka[1636] done
setup_proc: lookup done
setup_proc: pony express done
setup_done: pony[1637] done
debug: ca_engine_init: using RSA privsep engine
setup_done: queue[1638] done
setup_done: scheduler[1639] done
smtpd: setup done
debug: parent_send_config_ruleset: reloading
debug: parent_send_config: configuring pony process
debug: parent_send_config: configuring ca process
debug: init private ssl-tree
debug: parent -> ca: pipe closed
smtpd: process ca socket closed
debug: smtp: listen on 0.0.0.0 port 25 flags 0x401 pki "mail.example.com" ca "mail.example.com"
debug: pony: rsae_init
setup_proc: scheduler done
debug: bounce warning after 4h
debug: control -> klondike: pipe closed
debug: control agent exiting
debug: scheduler -> control: pipe closed
debug: scheduler agent exiting
setup_proc: queue done
debug: lka -> parent: pipe closed
debug: lookup agent exiting
debug: queue -> parent: pipe closed
debug: queue agent exiting

```
@Ekleog @obadz
