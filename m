From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ZNC: 1.6.2 -> 1.6.3, push 2015-12-07 -> 2016-07-28, module refactor
Date: Sun, 31 Jul 2016 09:55:44 +0000
Message-ID: <17394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17394
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated ZNC to 1.6.3, changed release URL to Git repository because only the latest release is published on the release page, which regularly breaks the build.
Also see #17427 to add better SSL support required for Let's Encrypt.

The module now builds a minimal configuration. The module allows to specify networks to be set up. Added an option to run ZNC under a specific group. Clarified and reworded some descriptions. Removed `defaultPassBlock` so that a user is forced to generate a password and does not use the hardcoded one.

Usage example:

``` nix
   services.znc = {
     enable = true;
     user = "znc";
     group = "letsencrypt";
     mutable = false;
     modulePackages = [ pkgs.zncModules.push ];
     confOptions = {
       userName = "user";
       passBlock = "Pass = …";
       modules = [ "adminlog" ];
       userModules = [ "block_motd" "bouncedcc" "ctcpflood" "flooddetach" "log" "push" ];
       networks = {
         "freenode" = {
           server = "chat.freenode.net";
           port = 6697;
           useSSL = true;
           channels = [ "nixos" ];
           modules = [ "simple_away" "sasl" ];
         };
         "efnet" = {
           server = "efnet.port80.se";
           port = 6667;
           useSSL = false;
           channels = [ "test" ];
           modules = [ "simple_away" "keepnick" ];
         };
       };
       nick = "nick";
       port = 5000;
       useSSL = true;
     };
   };
```

cc @offlinehacker @chexxor @viric 
###### Things done
- [ ] Tested using sandboxing
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17394
base-commit: ef12f4eab193e3e2e30a2d02f3ec190012c011af
