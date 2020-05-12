From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sshd: Current command vanished from the unit file, execution of the command list won't be resumed.
Date: Tue, 12 May 2020 13:50:26 +0000
Message-ID: <87669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87669
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am deploying the same NixOS configuration (with NixOps) from and to the following 2 commits on `nixos-20.03-small`channel:
- <https://github.com/NixOS/nixpkgs-channels/commit/e8cf1234d77ac2e9121306f46c64aca5c6910396>
- <https://github.com/NixOS/nixpkgs-channels/commit/3ffd8dc105283a69557335d4620124f4eff2a280>

For every deploy back and forth these 2 nixpkgs commits, I get the following warning:
```
May 12 13:13:42 myhostname systemd[1]: sshd.service: Current command vanished from the unit file, execution of the command list won't be resumed.
```
**Expected behavior**
No warning should be logged

**Additional context**
The warning is not logged anymore when overwriting the change introduced in commit 96ba0ca283607977620d31809d52396232074806 by adding this in my config:
```
systemd.services.sshd.stopIfChanged = mkForce true;
```
**Notify maintainers**
@edolstra

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.40, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  - openssh
  - nginx
  - and more …
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87669
