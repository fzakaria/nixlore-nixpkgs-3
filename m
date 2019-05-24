From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] Staging next
Date: Fri, 24 May 2019 11:14:52 +0000
Message-ID: <61657.c495579489@nixpkgs.nixlore.dev>
In-Reply-To: <61657@nixpkgs.nixlore.dev>
References: <61657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61657#issuecomment-495579489
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a glance it failed like
```
cd /build/source/build/doc/reference/libical-glib && /nix/store/4falj4r8a92r54im5kp6zj86lwm4qxg2-gtk-doc-1.30/bin/gtkdoc-fixxref --module=libical-glib --module-dir=. --extra-dir=.. --html-dir=share/gtk-doc/html/libical-glib
Traceback (most recent call last):
  File "/nix/store/4falj4r8a92r54im5kp6zj86lwm4qxg2-gtk-doc-1.30/bin/gtkdoc-fixxref", line 57, in <module>
    fixxref.Run(options)
  File "/nix/store/4falj4r8a92r54im5kp6zj86lwm4qxg2-gtk-doc-1.30/share/gtk-doc/python/gtkdoc/fixxref.py", line 54, in Run
    highlight.append_style_defs(os.path.join(options.module_dir, 'style.css'))
  File "/nix/store/4falj4r8a92r54im5kp6zj86lwm4qxg2-gtk-doc-1.30/share/gtk-doc/python/gtkdoc/highlight.py", line 50, in append_style_defs
    os.chmod(css_file_name, 0o664)
FileNotFoundError: [Errno 2] No such file or directory: './style.css'
```
Idk looks like the stuff with the css file which should have been fixed in https://github.com/NixOS/nixpkgs/pull/61598/commits/0e2768050a7fee157556679b31773b75a935d01d.
See https://gitlab.gnome.org/GNOME/gtk-doc/issues/84

Looks like they might have reverted what was breaking stuff on master https://gitlab.gnome.org/GNOME/gtk-doc/issues/84#note_516043

* https://gitlab.gnome.org/GNOME/gtk-doc/commit/ce9523e9990358407cbc4f34f6dc999e32a6679f
* https://gitlab.gnome.org/GNOME/gtk-doc/commit/9467f121fb728866a2366df65805aea1a587ac7e
