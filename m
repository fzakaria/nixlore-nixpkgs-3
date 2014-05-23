From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?error:_The_option_value_`environment.etc.unnamed-19.1.source'_i?= =?utf-8?q?n_`=E2=80=A6/nixpkgs/nixos/modules/services/audio/alsa.nix'_is_?= =?utf-8?q?not_a_path.?=
Date: Fri, 23 May 2014 16:51:27 +0000
Message-ID: <2732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2732
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@lenalee:/home/shana]# nixos-rebuild switch --show-trace
building Nix...
building the system configuration...
error: while evaluating the attribute `buildCommand' of the derivation `nixos-14.10.git.020b1bf' at /home/shana/programming/nixpkgs/nixos/modules/system/activation/top-level.nix:100:7:
while evaluating the attribute `sources' of the derivation `etc' at /home/shana/programming/nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /home/shana/programming/nixpkgs/nixos/modules/system/etc/etc.nix:19:20, called from undefined position:
while evaluating the attribute `source' at /home/shana/programming/nixpkgs/lib/attrsets.nix:135:44:
while evaluating anonymous function at /home/shana/programming/nixpkgs/lib/modules.nix:26:45, called from /home/shana/programming/nixpkgs/lib/attrsets.nix:135:52:
while evaluating the attribute `value' at /home/shana/programming/nixpkgs/lib/modules.nix:182:9:
while evaluating the option `environment.etc.unnamed-19.1.source':
while evaluating `id' at /home/shana/programming/nixpkgs/lib/trivial.nix:9:8, called from /home/shana/programming/nixpkgs/lib/modules.nix:180:15:
while evaluating `fold' at /home/shana/programming/nixpkgs/lib/lists.nix:26:19, called from /home/shana/programming/nixpkgs/lib/modules.nix:173:11:
while evaluating `fold'' at /home/shana/programming/nixpkgs/lib/lists.nix:29:15, called from /home/shana/programming/nixpkgs/lib/lists.nix:33:8:
while evaluating anonymous function at /home/shana/programming/nixpkgs/lib/modules.nix:173:22, called from /home/shana/programming/nixpkgs/lib/lists.nix:32:14:
The option value `environment.etc.unnamed-19.1.source' in `/home/shana/programming/nixpkgs/nixos/modules/services/audio/alsa.nix' is not a path.
```

Probably something to do with commits merged in with 444e3f6d51c1fbe7e5a53d467b2b7f0e5d9bcddd

CC merger @peti and author @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2732
