From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `localectl status` doesn't include X11 layout
Date: Sat, 30 Sep 2017 16:44:30 +0000
Message-ID: <29959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29959
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have no idea if this is a problem, but i seems suspicious, especially since I've been looking into some odd keyboard issues lately.

### Steps to reproduce

Run `localectl status`.
```
   System Locale: LANG=en_GB.UTF-8
       VC Keymap: uk
      X11 Layout: n/a
```
I would expect this to have the value of `services.xserver.layout` in the final bit (`gb` in my case).

## Technical details

* System: 18.03pre116572.9824ca6975 (Impala)
* Nix version: 1.11.5
* Nixpkgs version: 18.03pre116572.9824ca6975
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29959
