From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uptimed: No database
Date: Sat, 04 Feb 2017 17:09:58 +0000
Message-ID: <22437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22437
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Despite beeing installed for a few days now:

```bash
$ uprecords 
uptimed: no useable database found.
     #               Uptime | System                                     Boot up
----------------------------+---------------------------------------------------
->   1     0 days, 08:10:27 | Linux 4.9.5               Sat Feb  4 09:57:36 2017
----------------------------+---------------------------------------------------
NewRec     0 days, 08:10:26 | since                     Sat Feb  4 09:57:36 2017
    up     0 days, 08:10:27 | since                     Sat Feb  4 09:57:36 2017
  down     0 days, 00:00:00 | since                     Sat Feb  4 09:57:36 2017
   %up              100.000 | since                     Sat Feb  4 09:57:36 2017
```

it seems like the uptimed service does not find its database properly and prints just the current uptime.
I _guess_ this is because the database file gets recreated every boot. But that's only a shot into the blue guess.

## Technical details

* System: 17.03pre99626.f1ba2c8 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03pre99626.f1ba2c8"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22437
