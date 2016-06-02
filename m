From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QGtkStyle and unstyled Qt 5 applications
Date: Thu, 02 Jun 2016 12:33:42 +0000
Message-ID: <15926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15926
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run e.g. Dwarf Therapist (Qt 5.6 application) from `master`, I get:

```
QGtkStyle could not resolve GTK. Make sure you have installed the proper libraries.
```

and then window appears ugly and unstyled:

![Screenshot](https://i.imgur.com/DMYdpKY.png)

Interesting observations:
- `LD_DEBUG` shows that `libgtk-x11` and other libraries are tried to be loaded.
- There are mentions of `gtk-x11` string in `libQtWidgets`
- `qtbase.gtk` is not mentioned anywhere

I can't really remember if the themes actually got applied or there was some Qt default before.
### Steps to reproduce
1. Run `${dwarf-therapist}/bin/DwarfTherapist`
## Technical details
- NixOS version: `16.09.git.919db46 (Flounder) (919db46afd6cc9badb8d82985ec4697d3a0d5b6b)

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15926
