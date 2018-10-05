From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos system-activation: support activation scripts run in a user context
Date: Fri, 05 Oct 2018 01:37:44 +0000
Message-ID: <47842.c427220331@nixpkgs.nixlore.dev>
In-Reply-To: <47842@nixpkgs.nixlore.dev>
References: <47842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47842#issuecomment-427220331
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, it almost works, but it looks like the activation scripts are always "one build behind" here. ~~(In addition to needing to at least `systemctl --user restart nixos-activation.path`, not sure if the `systemctl --user daemon-reload` was necessary too.)~~ (See update)

Here's my test setup:

On top of 7f70ebf30b8ff3cb10edd593c4549700b34bcc10, applied the user-activation commit (e0e8874a8d0a55588d509641cf01c3c3d86ada65).

My configuration is as such:
```nix
{
  system.userActivationScripts.annoy = ''
    ${pkgs.libnotify}/bin/notify-send -a nixos -t 5000 -u critical "AAA"
  '';
}
```
Before doing `time sudo nixos-rebuild test`, I change the message to something (BBB, CCC, DDD...) when `test` finishes activating, I always see the previously expected message (so with the system having `BBB`, I see `AAA`).

I'm rebuilding without the patch, rebooting and checking what it takes so it works at the first `switch` adding that activation service.

* * *

Update:
```
.../nixos/nixpkgs ⬤  systemctl --user status nixos-activation.path
Unit nixos-activation.path could not be found.

.../nixos/nixpkgs 4 ⬤  sudo nixos-rebuild test
[...]

.../nixos/nixpkgs ⬤  systemctl --user status nixos-activation.path
● nixos-activation.path - Trigger user specific NixOS activation on /run/user/1000/.nixos-activate
   Loaded: loaded (/nix/store/bcmrl7v0vc5iraz6vvdmc95ga29lfw75-unit-nixos-activation.path/nixos-activation.>
   Active: inactive (dead)

.../nixos/nixpkgs ⬤  systemctl --user restart nixos-activation

.../nixos/nixpkgs ⬤  systemctl --user status nixos-activation
● nixos-activation.service - Run user specific NixOS activation
   Loaded: loaded (/nix/store/xd7205bfwqdchz5b6ff6rm5j8liq3vj0-unit-nixos-activation.service/nixos-activati>
   Active: inactive (dead) since Thu 2018-10-04 21:48:27 EDT; 1s ago
  Process: 10692 ExecStart=/nix/store/wws8a9lzkqhbvny1p1inpvx2jybkg007-unit-script-nixos-activation-start (>
 Main PID: 10692 (code=exited, status=0/SUCCESS)

Oct 04 21:48:26 ralphwiggum systemd[2414]: Starting Run user specific NixOS activation...
Oct 04 21:48:27 ralphwiggum systemd[2414]: Started Run user specific NixOS activation.
```
I don't know what it takes to make it "Active: active (waiting)", as even after a `restart` of the `.path`  it still was inactive, after restarting both the service and the path it started working :/.

Though, once it is active, it will solidly activate with the previous generation's script!
