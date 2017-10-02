From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasmashell crashing on NixOS 17.09
Date: Mon, 02 Oct 2017 03:26:28 +0000
Message-ID: <30011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30011
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

KDE is crashing for me on NixOS 17.09. When I run `plasmashell` from the terminal, I get this suggestive error message:

```
Cannot mix incompatible Qt library (version 0x50900) with this library (version 0x50901)                                             
KCrash: Attempting to start /nix/store/yxq5zwz7d1fh13l5s8y0kh90psy908l9-plasma-workspace-5.10.5-bin/bin/plasmashell from kdeinit     
sock_file=/run/user/1000/kdeinit5__0                                                                                                 
KCrash: Application 'plasmashell' crashing...
```



### Steps to reproduce

```bash
$ kquitapp5 plasmashell && plasmashell &
```
and then try searching for an app in the Application Launcher.

## Technical details

* System: 17.09.1451.d950babd0e (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1451.d950babd0e"
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30011
