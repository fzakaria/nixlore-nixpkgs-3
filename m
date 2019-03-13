From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Wed, 13 Mar 2019 15:54:52 +0000
Message-ID: <56922.c472484268@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-472484268
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, unfortunately that does not seem to change the behaviour.

Edit: Additionally moving {journal,timer,key}-db to `/var/lib/knot` did the trick!

```yaml
template:
  - id: default
    storage: /nix/store/rrip306yqhjf221z5aaaak9g5ar8az7i-zonefiles
    dnssec-signing: on
    zonefile-sync: -1
    zonefile-load: difference
    journal-content: changes
    journal-db: /var/lib/knot/journal
    kasp-db: /var/lib/knot/kasp
    timer-db: /var/lib/knot/timer
```

```
Mar 13 17:05:25 juno knotd[27485]: info: starting server
Mar 13 17:05:25 juno knotd[27485]: info: [_acme.example.com.] zone file parsed, serial 1552493084
Mar 13 17:05:25 juno knotd[27485]: notice: [_acme.example.com.] DNSSEC, KSK submission, waiting for confirmation
Mar 13 17:05:25 juno knotd[27485]: info: [_acme.example.com.] DNSSEC, key, tag 20176, algorithm ECDSAP256SHA256, KSK, public, ready, active
Mar 13 17:05:25 juno knotd[27485]: info: [_acme.example.com.] DNSSEC, key, tag 30650, algorithm ECDSAP256SHA256, public, active
Mar 13 17:05:25 juno knotd[27485]: info: [_acme.example.com.] DNSSEC, signing started
Mar 13 17:05:25 juno knotd[27485]: info: [_acme.example.com.] DNSSEC, successfully signed
Mar 13 17:05:25 juno knotd[27485]: info: [_acme.example.com.] loaded, serial none -> 1552493084 -> 1552493085, 1375 bytes
Mar 13 17:05:25 juno knotd[27485]: info: [_acme.example.com.] DNSSEC, next signing at 2019-03-20T17:05:25
Mar 13 17:05:25 juno knotd[27485]: info: server started in the foreground, PID 27485
``
