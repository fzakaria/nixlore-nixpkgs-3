From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.crashDump.enable = true` severely overheats CPU
Date: Sun, 11 Aug 2019 07:15:02 +0000
Message-ID: <66464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66464
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On NixOS generations with boot.crashDump.enable = true, my CPU temperature is consistently > 99° C (and fans at 100%) while my "CPU usage" (according to polybar) is <10%.

I'd provide more debugging information but I'm currently too afraid of damaging my hardware to explore without a plan in mind (CPU temps were peaking at 105° C).

**To Reproduce**
(I am using a Macbook Pro 12,1)
1. add `boot.crashDump.enable = true` to `configuration.nix`
2. `sudo nixos-rebuild boot`
3. Boot to new generation
4. CPU is severely overheating
5. Boot to previous generation (the one w/out crashDump)
6. Everything is working normally

**Expected behavior**
I expected a NixOS generation with `crashDump` installed to only slightly slow down my system, without causing overheating.

**Additional context**
I am trying to use `crashDump` in an attempt to debug #61851.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.19, NixOS, 19.03.173172.a607a931f6f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ajanse): `"unstable-19.09pre185259.362be9608c3"`
 - channels(root): `"nixos-19.03.173172.a607a931f6f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- boot.crashDump
```
(I'm not sure if I populated the above code block correctly)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66464
