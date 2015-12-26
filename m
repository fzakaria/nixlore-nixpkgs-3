From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: string quoting in `Man configuration.nix` is broken
Date: Sat, 26 Dec 2015 19:02:24 +0000
Message-ID: <11965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11965
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for example, here's an excerpt
```
       boot.kernel.sysctl
           Runtime parameters of the Linux kernel, as set by sysctl(8). Note that sysctl parameters names must be
           enclosed in quotes (e.g.  "vm.swappiness" instead of vm.swappiness). The value of each parameter may be a
           string, integer, boolean, or null (signifying the option will not appear at all).

           Type: attribute set of sysctl option values

           Default:{ }

           Example:{ net.ipv4.tcp_syncookies = false; vm.swappiness = 60; }

           Declared by:
               <nixpkgs/nixos/modules/config/sysctl.nix>

```
note that it explicitly instructs to write `"vm.swappiness"` with quotes, but the example doesn't have them. This may be a problem with how the docs are generated from the nix expressions

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11965
