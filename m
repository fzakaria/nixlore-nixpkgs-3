From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Tue, 21 Jan 2014 14:12:48 +0000
Message-ID: <247.c32887858@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-32887858
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've packaged most of the remaining gnome3 core software, last bit missing is `gnome-shell`. 

`gnome-shell` fails to compile GIR files (gobject introspection). Gnome developers are saying we are linking against different gtk3 version that headers are included from.

Error:

```
building Shell-0.1.gir
  GISCAN   Shell-0.1.gir

(lt-gnome-shell:5650): GLib-GObject-WARNING **: specified instance size for type 'ShellEmbeddedWindow' is smaller than the parent type's 'GtkWindow' instance size

(lt-gnome-shell:5650): GLib-CRITICAL **: g_once_init_leave: assertion 'result != 0' failed
Invalid GType function: 'shell_embedded_window_get_type'

** (lt-gnome-shell:5650): ERROR **: Failed to extract GType data: Function 'shell_embedded_window_get_type' returned G_TYPE_INVALID
Command '['./gnome-shell', '--introspect-dump=/tmp/nix-build-gnome-shell-3.10.2.1.drv-1/tmp-introspectaPbggB/functions.txt,/tmp/nix-build-gnome-shell-3.10.2.1.drv-1/tmp-introspectaPbggB/dump.xml']' returned non-zero exit status -5
```

To test it out, checkout `gnome3/gnome-shell` branch and run `nix-build -A gnome3.gnome_shell`
