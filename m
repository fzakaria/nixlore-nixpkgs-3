From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk3 has a runtime dependency on glib.dev
Date: Fri, 09 Dec 2016 16:05:05 +0000
Message-ID: <21022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21022
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pavucontrol` depends on `glib.dev` and this dependency is introduced via `gtk3`.

### Steps to reproduce

```
$ grep -R $(nix-build -A glib.dev) $(nix-build -A gtk3)
Binary file /nix/store/0dq80h3lm1lk6ics1a57qfzhj8686bir-gtk+3-3.22.4/lib/libgtk-3.so matches
Binary file /nix/store/0dq80h3lm1lk6ics1a57qfzhj8686bir-gtk+3-3.22.4/lib/libgtk-3.so.0.2200.4 matches
Binary file /nix/store/0dq80h3lm1lk6ics1a57qfzhj8686bir-gtk+3-3.22.4/lib/libgtk-3.so.0 matches
```

The exact culprit seems to be 
```
/nix/store/d77mcvm3qc1incky0zwn744anxn8d1qk-glib-2.50.2-dev/include/glib-2.0/gobject/gobjectnotifyqueue.c
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21022
