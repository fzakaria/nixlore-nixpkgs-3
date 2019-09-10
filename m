From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl suspend doesn't work as user
Date: Tue, 10 Sep 2019 22:53:44 +0000
Message-ID: <68462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68462
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in the wheel group but when I try to suspend it does not work instead I get:

> ~ $ systemctl suspend
> Failed to set wall message, ignoring: Interactive authentication required.
> Failed to suspend system via logind: Interactive authentication required.
> Failed to start suspend.target: Interactive authentication required.
> See system logs and 'systemctl status suspend.target' for details.

**To Reproduce**

> systemctl suspend

**Expected behavior**
Suspend get's initiated

**Additional context**

> ~ $ groups
> users wheel...

```
  users.extraUsers.USER = {
    extraGroups = [ "networkmanager" "wheel" "libvirtd" "docker"];
    isNormalUser = true;
    uid = 1000;
  };
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.03.173426.541d9cce8af (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(USER): `"nixos-19.03.173147.77295b0bd26"`
 - channels(root): `"nixos-19.03.173426.541d9cce8af"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68462
