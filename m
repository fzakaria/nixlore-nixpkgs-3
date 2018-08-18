From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 4.2.8 -> 5.0.0
Date: Sat, 18 Aug 2018 02:14:16 +0000
Message-ID: <44784.r147416516@nixpkgs.nixlore.dev>
In-Reply-To: <44784@nixpkgs.nixlore.dev>
References: <44784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44784#pullrequestreview-147416516
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Error output in "dashboard" of the app, but same exact behaviour with current 4.2.8 in nixpkgs-unstable.
```
Traceback (most recent call last):
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/gui/viewmanager.py", line 966, in __create_page
    page_display = page.get_display()
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/gui/views/pageview.py", line 389, in get_display
    self.top = self.build_interface()
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/plugins/view/dashboardview.py", line 64, in build_interface
    top = self.build_widget()
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/plugins/view/dashboardview.py", line 75, in build_widget
    self.dbstate, self.uistate)
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/gui/widgets/grampletpane.py", line 1044, in __init__
    self.dbstate, self.uistate)
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/gui/widgets/grampletpane.py", line 178, in make_requested_gramplet
    getattr(module, opts["content"])(gui)
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/gen/plug/_gramplet.py", line 64, in __init__
    self.init()
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/plugins/gramplet/welcomegramplet.py", line 76, in init
    self.gui.WIDGET = self.build_gui()
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/plugins/gramplet/welcomegramplet.py", line 89, in build_gui
    self.texteditor = StyledTextEditor()
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/gui/widgets/styledtexteditor.py", line 195, in __init__
    self.toolbar = self._create_toolbar()
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/gui/widgets/styledtexteditor.py", line 475, in _create_toolbar
    fonts = SystemFonts()
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/gui/utils.py", line 344, in __init__
    SystemFonts.__FONTS = [family.get_name() for family in families]
  File "/nix/store/pfdr1xa165jvwgglg8ij0z1j8bg296ik-gramps-4.2.8/lib/python3.6/site-packages/gramps/gui/utils.py", line 344, in <listcomp>
    SystemFonts.__FONTS = [family.get_name() for family in families]
UnicodeDecodeError: 'utf-8' codec can't decode byte 0xe9 in position 3: invalid continuation byte
```
So this gets approval only because *it's seemingly already having the same issue*. This package would need a bit of care from a human to figure out what's wrong though.

As for aarch64, it [does build](https://gist.github.com/613a112d5af1aed1e80ee00a3478ff86), though does poorly when compilers need, too, to be rebuilt.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
