From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?attribute_=E2=80=98localtime=E2=80=99_missing_(cron_service)?=
Date: Thu, 10 Aug 2017 20:02:55 +0000
Message-ID: <28116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28116
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey :)
## Issue description
After updating my nixpkgs to a more current version I am unable to deploy a system via NixOps:
```
λ becky nixos.wiki → λ git master* → nixops deploy -d wiki --copy-only                                                            ~/documents/code/nixos.wiki                           
building all machine configurations...
trace: warning: The services.postfix.extraConfig option was deprecated. Please use services.postfix.config instead.
error: attribute ‘localtime’ missing, at /home/fadenb/nixpkgs/nixos/modules/services/scheduling/cron.nix:125:31
(use ‘--show-trace’ to show detailed location information)
error: unable to build all machine configurations
```
It seems to be related to a0d464033c2bacffa9c05d27903fb03cd09ace46 (4f901203e8d1a0ded90a73e2670ce493ed051299).

I did not have `time.timeZone` configured. Once I set `time.timeZone = "UTC";` everything works as expected.

The documentation stated
`This is additionally now the default value for the option, which means that systems where the option has not been set explicitly will continue to use UTC but allow imperative timezone adjustments now.`
but has been changed to
`This value allows changing the timezone of a system imperatively using <command>timedatectl set-timezone</command>. The default timezone is still UTC.`.

Both variants do not imply I need to configure the timezone as it defaults to UTC. I believe this is a bug.

/cc @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28116
