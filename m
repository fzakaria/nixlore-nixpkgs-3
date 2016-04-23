From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why does Qt 5 setup hook add all Qt modules to propagated user env packages?
Date: Sat, 23 Apr 2016 19:46:13 +0000
Message-ID: <14937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14937
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to fix `dwarf-therapist` on master I ran into a strange issue. To reproduce, try building `dwarf-therapist` -- it should fail with:

```
rm: cannot remove '/nix/store/vzihksav0gb0f246ssbhx1g511n2z37k-dwarf-therapist-37.0.0/bin': Is a directory
```

Observe that the only `paths` member in `pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix` is `dwarf-therapist-original`. To observe its contents, build `dwarf-fortress-packages.dwarf-therapist-original` -- its `bin` should contain only two files. Then, try to add `ls $out/bin` to `postBuild` in the wrapper and observe this:

```
DwarfTherapist
dwarftherapist
moc
qdbuscpp2xml
qdbusxml2cpp
qdoc
qlalr
qmake
rcc
syncqt.pl
uic
```

What happens here? Does anyone have any idea where do these files come from?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14937
