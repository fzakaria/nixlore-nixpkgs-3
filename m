From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: munin-cron with ssh transport cannot find ssh
Date: Wed, 30 Oct 2019 16:26:59 +0000
Message-ID: <72309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72309
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

services.munin-cron.hosts = ''
      [foo]
      address ssh://foo -W 127.0.0.1:4949
'';

in /var/log/munin/.munin-update-wrapped.log:

2019/10/30 14:50:58 [ERROR] Munin::Master::UpdateWorker<foo> died with 'open3: exec of ssh -o ChallengeResponseAuthentication=no -o StrictHostKeyChecking=no -p 22 foo fa\
iled: No such file or directory at /nix/store/h0g8mv9v8x4kidiq24m74s92b3ps85fl-munin-2.0.43/lib/perl5/site_perl/Munin/Master/Node.pm line 112.'

manual fix:

systemd.services.munin-cron.path = [pkgs.openssh];

**To Reproduce**

services.munin-cron.enable = true;
and configure at least one node to which can the munin user ssh

**Expected behavior**
should work out of the box

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.03.173624.b6cfdceb7f9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09.840.8bf142e001b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  munin-cron
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72309
