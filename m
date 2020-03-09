From: "NicolasGuilloux" <NicolasGuilloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Mon, 09 Mar 2020 09:30:09 +0000
Message-ID: <81207.c596421074@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-596421074
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to reproduce again but on a different computer. Sadly, it is a different setup on KDE and I get different errors that block when I want to open the configuration window.

```
/nix/store/a376911dx3gpmflgq1d1rzpmkczba16k-ulauncher-4.4.0.r1/lib/python2.7/site-packages/ulauncher/util/image_loader.py:58: Warning: g_hash_table_lookup: assertion 'hash_table != NULL' failed
  return icon_theme.load_icon(icon_name, icon_size, Gtk.IconLookupFlags.FORCE_SIZE)
Cannot get default EGL display: EGL_BAD_PARAMETER
Cannot create EGL context: invalid display (last error: EGL_SUCCESS)
2020-03-09 10:15:44,226 | WARNING | ulauncher.util.image_loader: load_image() | Could not load image /nix/store/a376911dx3gpmflgq1d1rzpmkczba16k-ulauncher-4.4.0.r1/share/ulauncher/media/stackoverflow-icon.svg. E: gdk-pixbuf-error-quark: Impossible de reconnaître le format d’image du fichier « /nix/store/a376911dx3gpmflgq1d1rzpmkczba16k-ulauncher-4.4.0.r1/share/ulauncher/media/stackoverflow-icon.svg » (3)
```

The first line is when I start the application itself. The 2 lines in the middle are print in the console when I open the configuration window.

And finally the last line is related to this issue I guess: https://source.puri.sm/Librem5/OS-issues/issues/17 

Tonight (french timezone), I'll try to reproduce the `websocket` error but it seems to appear whenever I add an extension, whatever the extension is.
