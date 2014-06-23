From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos] Problem setting extraGroups for a user
Date: Mon, 23 Jun 2014 15:57:19 +0000
Message-ID: <3071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3071
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following in my configuration file, the user `cassou` only belongs to group `nogroup`. I was expecting `cassou` to belong to `wheel` at least.

```
users.extraUsers.cassou = {
   createHome = true;
   home = "/home/cassou";
   description = "Damien Cassou";
   extraGroups = [ "wheel" ];
   useDefaultShell = true;
   uid = 1000;
 };
```

I _did not_ use any imperative shell command to create the user. Moreover, I created the user with this configuration right from the beginning: i.e., I didn't add the `extraGroups` option at a latter time.

It looks like each of these solutions (taken separately) fixed my problem:
1. either add an `group = "users"` attribute
2. or switching to `mutableUsers = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3071
