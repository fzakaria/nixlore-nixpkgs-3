From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra fails to start on recent nixpkgs
Date: Mon, 11 Nov 2019 17:31:52 +0000
Message-ID: <73235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73235
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hydra` fails to start on recent `nixpkgs`. Here's the output from an integration test that I run on `hydra`:

```
hydra# [   18.182657] 7cynf5w6hq779j9sdnjhz15xsf3pkvpr-unit-script-hydra-init-pre-start[770]: CREATE EXTENSION
hydra# [   18.186201] sudo[790]: pam_unix(sudo:session): session closed for user postgres
hydra# [   18.273111] hydra-init[796]: Base class package "DBIx::Class::Schema" is empty.
hydra# [   18.275013] hydra-init[796]:     (Perhaps you need to 'use' the module which defines that package first,
hydra# [   18.277712] hydra-init[796]:     or make that module available in @INC (@INC contains: /nix/store/11ij8viyddsjh51559yy6d24wwjx72c5-hydra-2019-08-30/libexec/hydra/lib /nix/store/yhnzybmrwddh4qj82hn42x1mdhf7awhk-hydra-perl-deps/lib/perl5/site_perl/5.30.0/x86_64-linux-thread-multi /nix/store/yhnzybmrwddh4qj82hn42x1mdhf7awhk-hydra-perl-deps/lib/perl5/site_perl/5.30.0 /nix/store/yhnzybmrwddh4qj82hn42x1mdhf7awhk-hydra-perl-deps/lib/perl5/site_perl /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/site_perl/5.30.0/x86_64-linux-thread-multi /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/site_perl/5.30.0 /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/site_perl /nix/store/yhnzybmrwddh4qj82hn42x1mdhf7awhk-hydra-perl-deps/lib/perl5/site_perl/5.30.0/x86_64-linux-thread-multi /nix/store/yhnzybmrwddh4qj82hn42x1mdhf7awhk-hydra-perl-deps/lib/perl5/site_perl/5.30.0 /nix/store/yhnzybmrwddh4qj82hn42x1mdhf7awhk-hydra-perl-deps/lib/perl5/site_perl /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/site_perl/5.30.0/x86_64-linux-thread-multi /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/site_perl/5.30.0 /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/site_perl /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/site_perl/5.30.0/x86_64-linux-thread-multi /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/site_perl/5.30.0 /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/5.30.0/x86_64-linux-thread-multi /nix/store/04lklq7fivi9bc5lvbcsrggrg31i01sf-perl-5.30.0/lib/perl5/5.30.0).
hydra# [   18.301568] hydra-init[796]:  at /nix/store/11ij8viyddsjh51559yy6d24wwjx72c5-hydra-2019-08-30/libexec/hydra/lib/Hydra/Schema.pm line 10.
hydra# [   18.317965] hydra-init[796]: BEGIN failed--compilation aborted at /nix/store/11ij8viyddsjh51559yy6d24wwjx72c5-hydra-2019-08-30/libexec/hydra/lib/Hydra/Schema.pm line 10.
hydra# [   18.324153] hydra-init[796]: Compilation failed in require at /nix/store/11ij8viyddsjh51559yy6d24wwjx72c5-hydra-2019-08-30/bin/.hydra-init-wrapped line 4.
hydra# [   18.327198] hydra-init[796]: BEGIN failed--compilation aborted at /nix/store/11ij8viyddsjh51559yy6d24wwjx72c5-hydra-2019-08-30/bin/.hydra-init-wrapped line 4.
hydra# [   18.331242] systemd[1]: hydra-init.service: Main process exited, code=exited, status=255/EXCEPTION
hydra# [   18.335052] systemd[1]: hydra-init.service: Failed with result 'exit-code'.
hydra# [   18.338159] systemd[1]: Failed to start hydra-init.service.
hydra# [   18.342252] systemd[1]: Dependency failed for hydra-notify.service.
hydra# [   18.346412] systemd[1]: hydra-notify.service: Job hydra-notify.service/start failed with result 'dependency'.
hydra# [   18.349255] systemd[1]: Dependency failed for hydra-server.service.
hydra# [   18.351911] systemd[1]: hydra-server.service: Job hydra-server.service/start failed with result 'dependency'.
hydra# [   18.354321] systemd[1]: Dependency failed for hydra-queue-runner.service.
hydra# [   18.356601] systemd[1]: hydra-queue-runner.service: Job hydra-queue-runner.service/start failed with result 'dependency'.
hydra# [   18.359264] systemd[1]: Dependency failed for hydra-evaluator.service.
hydra# [   18.364489] systemd[1]: hydra-evaluator.service: Job hydra-evaluator.service/start failed with result 'dependency'.
hydra# [   18.370906] systemd[1]: Dependency failed for Automate Hydra's initial manual setup.
hydra# [   18.373160] systemd[1]: hydra-manual-setup.service: Job hydra-manual-setup.service/start failed with result 'dependency'.
hydra# [   18.376663] systemd[1]: Started hydra-send-stats.service.
hydra# [   18.379425] systemd[1]: Reached target Multi-User System.
hydra# [   18.381445] systemd[1]: Startup finished in 4.812s (kernel) + 13.495s (userspace) = 18.308s.
hydra# [   18.682157] a4rb1y000hdrcr3q1j82a4s47iqs29f0-unit-script-postgresql-start[658]: 2019-11-02 20:54:07.191 GMT [800] ERROR:  relation "systemstatus" does not exist at character 20
hydra# [   18.684520] a4rb1y000hdrcr3q1j82a4s47iqs29f0-unit-script-postgresql-start[658]: 2019-11-02 20:54:07.191 GMT [800] STATEMENT:  select status from SystemStatus where what = 'queue-runner'
hydra# [   18.690843] hydra-send-stats[797]: error: ERROR:  relation "systemstatus" does not exist
hydra# [   18.692838] hydra-send-stats[797]: LINE 1: select status from SystemStatus where what = 'queue-runner'
hydra# [   18.695114] hydra-send-stats[797]:                            ^
hydra# [   18.697927] hydra-send-stats[797]: cannot get queue runner stats
```

The failure was caused by something between 8b0beaedd2efe8207c9bb28b5fab20c176a6d8e3 and f8d639b0188ddc9f58463f8f62beb67fb0137211, presumably the Perl DBD updates that occured during that time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73235
