From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 30 Jul 2024 13:45:55 +0000
Message-ID: <67576.c2258393021@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2258393021
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[git.sr.ht/~fd/nix-configs#gimp-devel](https://git.sr.ht/~fd/nix-configs/tree/main/item/pkgs/gimp-devel) works great for me, thank you! I run it on Sway with Xwayland disabled, so the "normal" released version of Gimp from nixpkgs-24.05 gives me the pesky `Cannot open display: `.

One issue with this `gimp-devel` is that it crashes on exit for me. It doesn't make my life any harder but just wanted to share it...

```
❯ nix run https://git.sr.ht/~fd/nix-configs/archive/c1230e2f6383a8982d74475b20219b9455b42ffe.tar.gz#gimp-devel
This is a development version of GIMP.  Debug messages may appear here.

gimp_font_factory_load_names: 141 unsupported fonts were ignored. Set the GIMP_DEBUG_FONTS environment variable for a listing.
set device 'Wayland Pointer' to mode: disabled
/usr/bin/env: ‘gimp-script-fu-interpreter-3.0’: No such file or directory
GIMP-WARNING: gimp: gimp_wire_read(): error

/usr/bin/env: ‘gimp-script-fu-interpreter-3.0’: No such file or directory
GIMP-WARNING: gimp: gimp_wire_read(): error

/nix/store/zmlwq0ijfmz9rf9m46zbikam92cszc34-gimp-2.99.18/lib/gimp/2.99/plug-ins/python-console/pyconsole.py:165: SyntaxWarning: invalid escape sequence '\w'
  self.nonword_re = re.compile("[^\w\._]")
double free or corruption (fasttop)
/nix/store/zmlwq0ijfmz9rf9m46zbikam92cszc34-gimp-2.99.18/lib/gimp/2.99/extensions/org.gimp.extension.goat-exercises/goat-exercise-lua.lua: fatal error: Aborted
/nix/store/zmlwq0ijfmz9rf9m46zbikam92cszc34-gimp-2.99.18/lib/gimp/2.99/extensions/org.gimp.extension.goat-exercises/goat-exercise-lua.lua (pid:754467): [E]xit, show [S]tack trace or [P]roceed: jpeg-load: found Exif block (9166 bytes)
set device 'Wayland Wheel Scrolling' to mode: disabled
jpeg-load: found Exif block (9156 bytes)
jpeg-save: saving image comment (17 bytes)
/nix/store/zmlwq0ijfmz9rf9m46zbikam92cszc34-gimp-2.99.18/bin/gimp: fatal error: Segmentation fault
Cannot access memory at address 0x162d
Cannot access memory at address 0x1625
Cannot access memory at address 0x1625
Cannot access memory at address 0x162d
Cannot access memory at address 0x162d
Cannot access memory at address 0x1625
Cannot access memory at address 0x1625

(script-fu:754514): LibGimpBase-WARNING **: 09:37:54.296: script-fu: gimp_wire_read(): error
```
