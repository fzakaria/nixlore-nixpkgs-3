From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-channel --update && nix-env -u` caused one package to be replaced with another identically named one
Date: Tue, 22 Oct 2019 14:59:45 +0000
Message-ID: <71682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71682
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I performed an upgrade of all my nix packages using:

```
nix-channel --update && nix-env -u
```

After the upgrade, I discovered various parts of my system weren't working correctly. It turns out that this [dex](https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/X11/dex) (which is a tool I've been using to orchestrate startup tasks), had somehow gotten replaced with this [dex](https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/dex) which is some kind of OpenID related server.

I can't quite figure out how this happened, because based on `nix edit nixpkgs.dex`, the top level `dex` attribute still resolves to the old dex derivation (which is the one I want).

Here's the relevant diff in my manifest.nix:

```
|    {
| +    bin = {
| +      outPath = "/nix/store/41w4ll1xw67im5mvpibxy5zk54zq8hbf-dex-2.17.0-bin";
| +    };
|      meta = {
|        available = true;
|        description =
| -        "A program to generate and execute DesktopEntry files of the Application type";
| -      homepage = "https://github.com/jceb/dex";
| +        "OpenID Connect and OAuth2 identity provider with pluggable connectors";
| +      homepage = "https://github.com/dexidp/dex";
|        license = {
| -        fullName = "GNU General Public License v3.0 or later";
| -        shortName = "gpl3Plus";
| -        spdxId = "GPL-3.0-or-later";
| -        url = "http://spdx.org/licenses/GPL-3.0-or-later.html";
| +        fullName = "Apache License 2.0";
| +        shortName = "asl20";
| +        spdxId = "Apache-2.0";
| +        url = "http://spdx.org/licenses/Apache-2.0.html";
|        };
| -      name = "dex-0.8.0";
| -      outputsToInstall = [ "out" ];
| +      maintainers = [
| +        {
| +          email = "benley@gmail.com";
| +          github = "benley";
| +          githubId = 1432730;
| +          name = "Benjamin Staffin";
| +        }
| +        {
| +          email = "emery@vfemail.net";
| +          name = "Emery Hemingway";
| +        }
| +        {
| +          email = "lucabru@src.gnome.org";
| +          github = "lethalman";
| +          githubId = 480920;
| +          name = "Luca Bruno";
| +        }
| +      ];
| +      name = "dex-2.17.0";
| +      outputsToInstall = [ "bin" ];
|        platforms = [
|          "aarch64-linux"
|          "armv5tel-linux"
|          "armv6l-linux"
| +        "armv7a-linux"
|          "armv7l-linux"
|          "mipsel-linux"
| +        "i686-cygwin"
| +        "i686-freebsd"
|          "i686-linux"
| +        "i686-netbsd"
| +        "i686-openbsd"
| +        "x86_64-cygwin"
| +        "x86_64-freebsd"
|          "x86_64-linux"
| +        "x86_64-netbsd"
| +        "x86_64-openbsd"
| +        "x86_64-solaris"
| +        "x86_64-darwin"
| +        "i686-darwin"
| +        "aarch64-darwin"
| +        "armv7a-darwin"
|          "powerpc64le-linux"
|          "riscv32-linux"
|          "riscv64-linux"
|        ];
|        position =
| -        "/nix/store/algz4012f7ys7f7r2b50k8cw727a50wc-nixpkgs-20.03pre194957.bef773ed53f/nixpkgs/pkgs/tools/X11/dex/default.nix:27";
| -    };
| -    name = "dex-0.8.0";
| -    out = {
| -      outPath = "/nix/store/0cn119f7ghm1j91mfpav5q6d4zjr282d-dex-0.8.0";
| +        "/nix/store/xjnrscy32dml755k9a699fas9hs95z33-nixpkgs-20.03pre197510.4b0508a5853/nixpkgs/pkgs/servers/dex/default.nix:30";
|      };
| -    outPath = "/nix/store/0cn119f7ghm1j91mfpav5q6d4zjr282d-dex-0.8.0";
| -    outputs = [ "out" ];
| +    name = "dex-2.17.0";
| +    outPath = "/nix/store/41w4ll1xw67im5mvpibxy5zk54zq8hbf-dex-2.17.0-bin";
| +    outputs = [ "bin" ];
|      system = "x86_64-linux";
|      type = "derivation";
|    }
```

My question is about what the expected semantics of `nix-env -u` are (I had been assuming it always uses the `meta.position` field to figure out what to upgrade to, but apparently this is wrong), and how I can avoid messing up my system like this in the future. Thanks.

## Technical details

```
copying path '/nix/store/s56xhxkzpjx2z7f81p734am5ryb9hymw-nix-info' from 'https://cache.nixos.org'...
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7-arch1-1-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixpkgs-19.09pre191005.9103b70a933"`
 - channels(ankh): `"nixpkgs-20.03pre197510.4b0508a5853"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71682
