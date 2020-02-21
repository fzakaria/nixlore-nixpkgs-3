From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma5 activation scripts fails with unset/null XDG_CONFIG_HOME
Date: Fri, 21 Feb 2020 11:00:26 +0000
Message-ID: <80713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80713
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After upgrade to 20.03 nixos-activation.service don't start .

Error log:
● nixos-activation.service - Run user-specific NixOS activation
   Loaded: loaded (/nix/store/jcv2nvwkdc4hlhfx2dcchw3xgnmgyk8n-unit-nixos-activation.service/nixos-activation.service; static; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fri 2020-02-21 11:57:14 CET; 8s ago
  Process: 11052 ExecStart=/nix/store/6hls8gx0c7prqf6gc2s1q9kp5w57jnb4-unit-script-nixos-activation-start (code=exited, status=1/FAILURE)
 Main PID: 11052 (code=exited, status=1/FAILURE)

lut 21 11:57:14 nixos systemd[1389]: Starting Run user-specific NixOS activation...
lut 21 11:57:14 nixos 6hls8gx0c7prqf6gc2s1q9kp5w57jnb4-unit-script-nixos-activation-start[11052]: /nix/store/6hls8gx0c7prqf6gc2s1q9kp5w57jnb4-unit-script-nixos-activation-start: line 22: XDG_CONFIG_HOME: parameter null or not set
lut 21 11:57:14 nixos systemd[1389]: nixos-activation.service: Main process exited, code=exited, status=1/FAILURE
lut 21 11:57:14 nixos systemd[1389]: nixos-activation.service: Failed with result 'exit-code'.
lut 21 11:57:14 nixos systemd[1389]: Failed to start Run user-specific NixOS activation.

I am using home manager but empty profile without home manager is also broken. After switch channel to 19.09 everything is OK.

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade to 20.03

**Additional context**
I am using KDE. Adding XDG_CONFIG_HOME to this file does not solve the problem completely. Service start but for ex. flatpak app not.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.19, NixOS, 20.03beta-475.71be729a58e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta-475.71be729a58e"`
 - channels(piotrek): `"home-manager, nixos-20.03pre212208.8130f3c1c2b, nixpkgs-20.03pre212208.8130f3c1c2b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80713
