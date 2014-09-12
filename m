From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix 1.7: nix-env --xml and nix-env --json differ a lot
Date: Fri, 12 Sep 2014 14:32:19 +0000
Message-ID: <4054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4054
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

question: why does nix-env --xml output differ from the --json output?
# problem
- the --xml output lacks attributes seen in the --json output
- the --json output lacks attributes seen in the --xml output

yet 'man nix-env' suggests that both should output the same information:
```
   --xml
       Print the result in an XML representation suitable for automatic processing by other tools. The root element is called
       items, which contains a item element for each available or installed derivation. The fields discussed below are all stored
       in attributes of the item elements.
   --json
       Print the result in a JSON representation suitable for automatic processing by other tools.
```
# --xml
```
nix-env -f '<nixpkgs>' -qa nix --out-path -A nix --xml
<?xml version='1.0' encoding='utf-8'?>
<items>
  <item attrPath="nix" name="nix-1.7" system="x86_64-linux">
    <output name="out" path="/nix/store/h9pz2p1nvgvaz46zm7kdpmxbmp78g2dg-nix-1.7" />
  </item>
</items>
```
# --json
```
nix-env -f '<nixpkgs>' -qa nix --out-path -A nix --json
{
    "nix": {
        "name": "nix-1.7",
        "system": "x86_64-linux",
        "meta": {
            "description": "The Nix Deployment System",
            "homepage": "http://nixos.org/",
            "license": {
                "fullName": "GNU Library General Public License v2 or later",
                "shortName": "LGPL-2.0+",
                "url": "http://spdx.org/licenses/LGPL-2.0+"
            },
            "maintainers": ["Eelco Dolstra <eelco.dolstra@logicblox.com>"],
            "platforms": ["i686-linux", "x86_64-linux", "armv5tel-linux", "armv7l-linux", "mips64el-linux", "x86_64-darwin", "i686-cygwin", "i686-freebsd", "x86_64-freebsd", "i686-openbsd", "x86_64-openbsd"],
            "position": "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/package-management/nix/default.nix:69"
        }
    }
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4054
