From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp: Unable to locate theme engine in module_path: "adwaita",
Date: Sat, 04 May 2019 16:22:00 +0000
Message-ID: <60918.c489341355@nixpkgs.nixlore.dev>
In-Reply-To: <60918@nixpkgs.nixlore.dev>
References: <60918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60918#issuecomment-489341355
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion. I still get the warnings:

```
$ nix-shell -p gnome3.gnome-themes-extra gimp
$ gimp

(gimp:736): Gtk-WARNING **: 19:18:45.188: Unable to locate theme engine in module_path: "adwaita",

(gimp:736): Gtk-WARNING **: 19:18:45.192: Unable to locate theme engine in module_path: "adwaita",
GIMP-Warning: Bad interpreter referenced in interpreter file /nix/store/m1ywvz46c5g0n6gbf846d1zgdivky7qy-gimp-2.10.10/lib/gimp/2.0/interpreters/pygimp.interp: python2

GIMP-Warning: Bad binary format string in interpreter file /nix/store/m1ywvz46c5g0n6gbf846d1zgdivky7qy-gimp-2.10.10/lib/gimp/2.0/interpreters/pygimp.interp
```

I also noticed it warns about interpreters. Maybe those should be fixed too? I have some issues with one plugin, not sure if that interpreter issue is related to that.
