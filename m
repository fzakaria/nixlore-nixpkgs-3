From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Polkit working incorrectly, always asks for password
Date: Thu, 20 Apr 2017 01:36:37 +0000
Message-ID: <25052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25052
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have attempted to add a rule that allows command to be run without a password. For some reason polkit seems to always ask for the user's password even when authorization shouldn't be needed.

### Steps to reproduce

Create a rule, for example :
```
    polkit = {
      enable = true;
      extraConfig = ''
      /* Allow members of the wheel group to execute the defined actions
      * without password authentication, similar to "sudo NOPASSWD:"
      */
      polkit.addRule(function(action, subject) {
        if ((action.id == "org.john.zfs" ||
             action.id == "org.john.zpool") &&
            subject.isInGroup("wheel"))
        {
            return polkit.Result.YES;
        }
      });
      '';
    };
```
With an associated action, which I have added by creating a package with writeTextFile and adding it to my system packages: :
```
environment.systemPackages = with pkgs;
    # Packages..
      ++ [ (pkgs.writeTextFile {
            name = "org.john.zfs.policy";
            destination = "/share/polkit-1/actions/org.john.zfs.policy";
            text = ''
            <?xml version="1.0" encoding="UTF-8"?>
            <!DOCTYPE policyconfig PUBLIC "-//freedesktop//DTD polkit Policy Configuration 1.0//EN"
            "http://www.freedesktop.org/software/polkit/policyconfig-1.dtd">
            <policyconfig>

              <vendor>John Ramsden</vendor>
              <vendor_url>https://ramsdenj.com/</vendor_url>

              <action id="org.john.zfs">
                <description>Run zfs</description>
                <message>Authentication is required to run zfs as (user=$(user), user.gecos=$(user.gecos), user.display=$(user.display)$
                <defaults>
                  <allow_any>yes</allow_any>
                  <allow_inactive>yes</allow_inactive>
                  <allow_active>yes</allow_active>
                </defaults>
                <annotate key="org.freedesktop.policykit.exec.path">${pkgs.zfs}/sbin/zfs</annotate>
              </action>

              <action id="org.john.zpool">
                <description>Run zpool status</description>
                <message>Authentication is required to run zpool status as (user=$(user), user.gecos=$(user.gecos), user.display=$(user.disp$
                <defaults>
                  <allow_any>yes</allow_any>
                  <allow_inactive>yes</allow_inactive>
                  <allow_active>yes</allow_active>
                </defaults>
                <annotate key="org.freedesktop.policykit.exec.path">${pkgs.zfs}/sbin/zpool</annotate>
              </action>

            </policyconfig>
            '';   } )
      ];

```
Now when I attempt to run `zfs <something>`, or `zpool <something>`, i'm always asked for my user's password. Shouldn't my command just run?

## Technical details

* System: (NixOS: 17.03.928.69d9061908 (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.928.69d9061908")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25052
