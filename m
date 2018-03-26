From: "smatting" <smatting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra service fails to start on nixos-18.03
Date: Mon, 26 Mar 2018 07:21:49 +0000
Message-ID: <37848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37848
X-GitHub-Login: smatting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With this service declartaion in `configuration.nix`

```
  services.hydra = {
    enable = true;
    port = 3000;
    hydraURL = "http://*ip-of-server*:3000";
    notificationSender = "hydra@example.com";
  };
```

the `hydra-server.service` fails to start:

```
  hydra-evaluator.service                                   loaded active running   hydra-evaluator.service
  hydra-init.service                                        loaded active exited    hydra-init.service
  hydra-queue-runner.service                                loaded active running   hydra-queue-runner.service
  hydra-send-stats.service                                  loaded active running   hydra-send-stats.service
● hydra-server.service                                      loaded failed failed    hydra-server.service
```

The logs show

```
Mar 26 09:27:10 nixos systemd[1]: Started hydra-server.service.
Mar 26 09:27:11 nixos hydra-server[4557]: [warn] Unicode::Encoding plugin is auto-applied, please remove this from your appclass and make sure to define "encoding" config
Mar 26 09:27:11 nixos hydra-server[4557]: Open of share file /var/lib/hydra/www/session_data failed: Permission denied at /nix/store/7s8hhkdb2spii3ydzlwmmglm8ssakrqw-hydra-perl-deps/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi/Cache/FastMmap.pm line 640.
Mar 26 09:27:11 nixos hydra-server[4557]: Compilation failed in require at /nix/store/7s8hhkdb2spii3ydzlwmmglm8ssakrqw-hydra-perl-deps/lib/perl5/site_perl/5.24.3/Catalyst/ScriptRunner.pm line 50.
Mar 26 09:27:11 nixos systemd[1]: hydra-server.service: Main process exited, code=exited, status=13/n/a
Mar 26 09:27:11 nixos systemd[1]: hydra-server.service: Failed with result 'exit-code'.
```

### Steps to reproduce

`systemctl start hydra-server.service`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.03pre131562.d843d7f21a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37848
