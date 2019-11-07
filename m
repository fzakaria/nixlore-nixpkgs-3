From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-agent: add agentPKCS11Whitelist option
Date: Thu, 07 Nov 2019 17:26:26 +0000
Message-ID: <71139.c551180804@nixpkgs.nixlore.dev>
In-Reply-To: <71139@nixpkgs.nixlore.dev>
References: <71139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71139#issuecomment-551180804
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this update, this error occurs:
```
building all machine configurations...
error: while evaluating the attribute 'buildCommand' of the derivation 'nixops-machines' at /home/user/works/src-nix/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating anonymous function at /nix/store/w21dnw3dqjgdxjg0awip6jcwdx947i5z-nixops-1.7/share/nix/nixops/eval-machine-info.nix:371:46, called from undefined position:
while evaluating the attribute 'activationScript' of the derivation 'nixos-system-NixOS-Test-20.03.git.16fee33' at /home/user/works/src-nix/nixpkgs/nixos/modules/system/activation/top-level.nix:102:5:
while evaluating the attribute 'system.activationScripts.script' at /home/user/works/src-nix/nixpkgs/nixos/modules/system/activation/activation-script.nix:68:9:
while evaluating 'textClosureMap' at /home/user/works/src-nix/nixpkgs/lib/strings-with-deps.nix:70:35, called from /home/user/works/src-nix/nixpkgs/nixos/modules/system/activation/activation-script.nix:89:18:
while evaluating 'id' at /home/user/works/src-nix/nixpkgs/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at /home/user/works/src-nix/nixpkgs/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at /home/user/works/src-nix/nixpkgs/lib/strings-with-deps.nix:77:38:
while evaluating the attribute 'sources' of the derivation 'etc' at /home/user/works/src-nix/nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:338:9:
while evaluating the option `environment.etc.systemd/user.source':
while evaluating the attribute 'mergedValue' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:370:5:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:370:32, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:370:19:
while evaluating 'check' at /home/user/works/src-nix/nixpkgs/lib/types.nix:246:15, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:371:10:
while evaluating the attribute 'buildCommand' of the derivation 'user-units' at /home/user/works/src-nix/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'text' of the derivation 'unit-ssh-agent.service' at /home/user/works/src-nix/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'text' at undefined position:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:338:9:
while evaluating the option `systemd.user.units.ssh-agent.service.text':
while evaluating the attribute 'isDefined' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:375:5:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:364:9:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:458:7:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:350:28, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:350:17:
while evaluating 'dischargeProperties' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:417:25, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:351:62:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:234:44:
while evaluating 'attrsToSection' at /home/user/works/src-nix/nixpkgs/nixos/modules/system/boot/systemd-lib.nix:104:20, called from /home/user/works/src-nix/nixpkgs/nixos/modules/system/boot/systemd.nix:342:13:
while evaluating 'mapAttrsToList' at /home/user/works/src-nix/nixpkgs/lib/attrsets.nix:233:23, called from /home/user/works/src-nix/nixpkgs/nixos/modules/system/boot/systemd-lib.nix:105:33:
while evaluating the attribute 'serviceConfig' at undefined position:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:338:9:
while evaluating the option `systemd.user.services.ssh-agent.serviceConfig':
while evaluating the attribute 'mergedValue' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:370:5:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:370:32, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:370:19:
while evaluating 'merge' at /home/user/works/src-nix/nixpkgs/lib/types.nix:283:20, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:373:8:
while evaluating 'filterAttrs' at /home/user/works/src-nix/nixpkgs/lib/attrsets.nix:124:23, called from /home/user/works/src-nix/nixpkgs/lib/types.nix:284:35:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/attrsets.nix:125:29, called from /home/user/works/src-nix/nixpkgs/lib/attrsets.nix:125:18:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/types.nix:284:51, called from /home/user/works/src-nix/nixpkgs/lib/attrsets.nix:125:62:
while evaluating the attribute 'ExecStart' at /home/user/works/src-nix/nixpkgs/lib/attrsets.nix:344:7:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/types.nix:284:86, called from /home/user/works/src-nix/nixpkgs/lib/attrsets.nix:344:15:
while evaluating the attribute 'optionalValue' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:377:5:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:364:9:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:458:7:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:350:28, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:350:17:
while evaluating 'dischargeProperties' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:417:25, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:351:62:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/types.nix:288:60:
attempt to call something which is not a function but a string, at /home/user/works/src-nix/nixpkgs/nixos/modules/programs/ssh.nix:254:17
Traceback (most recent call last):
  File "/nix/store/w21dnw3dqjgdxjg0awip6jcwdx947i5z-nixops-1.7/bin/..nixops-wrapped-wrapped", line 991, in <module>
    args.op()
  File "/nix/store/w21dnw3dqjgdxjg0awip6jcwdx947i5z-nixops-1.7/bin/..nixops-wrapped-wrapped", line 412, in op_deploy
    max_concurrent_activate=args.max_concurrent_activate)
  File "/nix/store/w21dnw3dqjgdxjg0awip6jcwdx947i5z-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1063, in deploy
    self.run_with_notify('deploy', lambda: self._deploy(**kwargs))
  File "/nix/store/w21dnw3dqjgdxjg0awip6jcwdx947i5z-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1052, in run_with_notify
    f()
  File "/nix/store/w21dnw3dqjgdxjg0awip6jcwdx947i5z-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1063, in <lambda>
    self.run_with_notify('deploy', lambda: self._deploy(**kwargs))
  File "/nix/store/w21dnw3dqjgdxjg0awip6jcwdx947i5z-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1003, in _deploy
    self.configs_path = self.build_configs(dry_run=dry_run, repair=repair, include=include, exclude=exclude)
  File "/nix/store/w21dnw3dqjgdxjg0awip6jcwdx947i5z-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 671, in build_configs
    raise Exception("unable to build all machine configurations")
Exception: unable to build all machine configurations
```
