From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "DNSSEC validation failed" when enabling resolved
Date: Sat, 10 Aug 2019 18:19:45 +0000
Message-ID: <66451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66451
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I enabled systemd-resolved since i thought it might work well with other systemd components and is a modern service.

But i have issues with DNS resolving after that.

```
Aug 10 19:55:37 X230 systemd-resolved[694]: DNSSEC validation failed for question org IN SOA: missing-key
Aug 10 19:55:37 X230 systemd-resolved[694]: DNSSEC validation failed for question org IN DNSKEY: missing-key
Aug 10 19:55:37 X230 systemd-resolved[694]: DNSSEC validation failed for question mailbox.org IN DS: missing-key
Aug 10 19:55:37 X230 systemd-resolved[694]: DNSSEC validation failed for question mailbox.org IN DNSKEY: missing-key
Aug 10 19:55:37 X230 systemd-resolved[694]: DNSSEC validation failed for question office.mailbox.org IN A: missing-key
```

I expect that with option `services.resolved.dnssec = "true"`, but default is `"allow-downgrade"` when https://nixos.org/nixos/options.html#resolved is correct.

**To Reproduce**
Steps to reproduce the behavior:
1. `services.resolved.enable = true;`
2. open nixos.org in chromium
3. DNS resolving failed

**Expected behavior**
Fast and reliable DNS resolving.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.63, NixOS, 19.03.173221.9ca57dc9171 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.173221.9ca57dc9171, nixos-hardware, nixos-unstable-19.09pre186857.239fffc90d7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: system/boot/resolved
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66451
