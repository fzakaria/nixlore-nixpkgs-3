From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bind: Allow to set extra options
Date: Mon, 07 May 2018 01:37:59 +0000
Message-ID: <40053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40053
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BIND doesn't allow the options section (or any section I'd guess) to be defined more than once, so whenever you want to set an additional option you're stuck using weird hacks like this:

```nix
{ services.bind.forwarders = lib.mkForce [ "}; empty-zones-enable no; #" ]; }
```

This basically exploits the fact that values coming from the module options aren't escaped and thus works in a similar vain to how SQL injection works.

Another option would be to just set `configFile` to a file that includes all the options, including zones. That obviously makes the configuration way less extensible and more awkward to use with the module system.

To make sure this change does work correctly I added a small test just for that. The test could use some improvements, but better to have a test rather than none at all. For a future improvement the test could be merged with the NSD test, because both use the same zone file format.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40053
base-commit: 2b499afa63f01473a19c7166c1f3750fa45a1bab
