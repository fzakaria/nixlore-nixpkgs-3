From: "fxkrait" <fxkrait@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evince 'Save Current Settings as Default' does not work.
Date: Mon, 20 Apr 2020 04:17:30 +0000
Message-ID: <85593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85593
X-GitHub-Login: fxkrait
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`Evince` does not save the `'Night Mode'` setting after clicking `'Save Current Settings as Default'` and relaunching the application.

**To Reproduce**
Steps to reproduce the behavior:
1. Open a PDF in Evince
2. enable 'Night Mode'
3. click 'Save Current Settings as Default'
4. close Evince.
5. Open a new PDF in Evince.
6. Notice 'Night Mode' is no longer enabled.

**Expected behavior**
Settings should stick, and `'Night Mode'` should remain enabled.

**Additional context**
`CLI` outputs after clicking `'Save Current Settings as Default'`:

`(evince:8395): dconf-WARNING **: 21:20:45.544: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files`

I'm not running Gnome, I'm using EXWM.


**Notify maintainers**
@jtojnar 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.115, NixOS, 19.09.2407.b67bc34d4e3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2407.b67bc34d4e3"`
 - channels(greghab): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85593
