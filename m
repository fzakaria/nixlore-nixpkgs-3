From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can one control the encoding used by writeText ?
Date: Wed, 02 May 2018 04:44:07 +0000
Message-ID: <39847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39847
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've been working on a home-manager module to generate email MUA/MTA/MRA configs (since I like to use several). 
I seem to have a problem with the encoding of the generated file (us-ascii) and I would like home-manager to write an unicode one instead of us-ascii one:
https://github.com/pazz/alot/issues/1238

The pseudocode is 
```
let       
configFile =mailAccounts:  pkgs.writeText "alot.conf" ("my conf");
in
{
...
xdg.configFile."alot/config".source = configFile config.mail.accounts;
}
```

How can I specify the encoding ?

## Technical details
nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39847
