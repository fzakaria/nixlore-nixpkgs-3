From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh.listenAddresses cause an infinite recursion
Date: Mon, 13 Apr 2015 06:31:12 +0000
Message-ID: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

with current master branch my nixos modules do not work anymore. I get an "infinite recursion encountered"

`git bisect` tells me that commit 1d62ad474694c0717017c2c8aa79909a890407b5 is the evil one.

My modules look like this:

http://nixpaste.noip.me/raw/Ulg5mEaj

And here is the `--show-trace` output:

http://nixpaste.noip.me/raw/Oa5NzJIt

I import the module in my configuration.nix like this:

```
imports =
    [
      ./hardware-configuration.nix
      ./snmpd.nix
      ./kled-hdd.nix
      ./kled-net.nix
      ./btrsnap.nix
      ./dovecot.nix
      ./fetch-nixos-irc.nix
      ./htpasswd-file.nix
      ./containers.nix
      ./mosix.nix
    ];
```

@shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7354
