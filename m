From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Linux audit subsystem
Date: Thu, 02 Jul 2020 02:18:43 +0000
Message-ID: <11864.c652739933@nixpkgs.nixlore.dev>
In-Reply-To: <11864@nixpkgs.nixlore.dev>
References: <11864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11864#issuecomment-652739933
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to run auditd via the nixos module (`security.auditd.enable = true;`) using the default config from `${pkgs.audit}/etc/audit/auditd.conf`. When I change the dispatcher path in the config from `/sbin/audispd` to a path in the nix store I get this error message:
```
Jul 01 10:11:18 nix systemd[1]: Started Linux Audit daemon.
Jul 01 10:11:18 nix auditd[1340]: /nix/store/b1il5hffy1ynyqkrld285mh3nnaxl04y-audit-2.8.5-bin/sbin/audispd permissions should be 0750 or 0755
Jul 01 10:11:18 nix auditd[1340]: The audit daemon is exiting.
Jul 01 10:11:18 nix systemd[1]: auditd.service: Main process exited, code=exited, status=6/NOTCONFIGURED
Jul 01 10:11:18 nix systemd[1]: auditd.service: Failed with result 'exit-code'.
```
Because of these lines https://github.com/linux-audit/audit-userspace/blob/v2.8.5/src/auditd-config.c#L771-L778 auditd checks the permissions of the audisp binary. The nix store being read-only, the permissions are 0555. This permission check is removed in the latest unreleased version of auditd though.

I'm trying to patch this code to allow 0550 and 0555 or use a newer version but modifying audit causes a mass rebuild for me which is currently failing on some other packages, so I haven't got around to testing it yet.
