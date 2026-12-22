From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomlplusplus: 3.5.1 -> 3.5.2
Date: Tue, 22 Dec 2026 20:03:30 +0000
Message-ID: <606010.c7965762826@nixpkgs.nixlore.dev>
In-Reply-To: <606010@nixpkgs.nixlore.dev>
References: <606010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606010#issuecomment-7965762826
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606010`
Commit: `578e8f339a4d46a1de95e73032ae1cb3ecf46d7f`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- nixl
- python313Packages.nixl
- python314Packages.nixl

  ❌ 5 packages failed to build:

- hyprlandPlugins.hyprtasking
- nordend
- hyprlandPlugins.imgborders
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprgrass

  ✅ 68 packages built:

- circt
- hyprcursor
- bibata-caelestia
- buildbox
- buildstream
- fusesoc
- goldendict-ng
- in-formant
- hyprland
- hyprmoncfg
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hypr-darkwindow
- hdrop
- mcy
- mesonlsp
- noctalia-greeter
- hyprlandPlugins.hy3
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.hyprspace
- noctalia
- hyprshade
- hyprlandPlugins.hyprfocus
- hyprshot
- hyprlandPlugins.hypr-dynamic-cursors
- hyprshell
- luciole
- grimblast
- python313Packages.yosys
- python314Packages.edalize
- python313Packages.edalize
- yosys (python314Packages.yosys)
- sby
- python314Packages.amaranth
- python314Packages.amaranth-boards
- slang-format
- python314Packages.amaranth-soc
- sv-lang
- tomlplusplus
- pineconemc-unwrapped
- slang-server
- umbriel
- xdg-desktop-portal-umbriel
- xemu
- prismlauncher-unwrapped
- python313Packages.amaranth
- python313Packages.amaranth-soc
- silice
- python313Packages.amaranth-boards
- python313Packages.luna-usb
- python313Packages.luna-soc
- python314Packages.luna-usb
- python314Packages.luna-soc
- vacask
- yosys-ghdl
- spaghettikart
- caelestia-shell
- python314Packages.cynthion
- cynthion
- glasgow
- python313Packages.cynthion
- vimPlugins.slang-server-nvim
- openroad
- librelane
- pineconemc
- prismlauncher
- nwg-panel
- yosys-bluespec

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprtasking
<pre>../src/layout/grid.cpp:576:75: error: &#x27;class State::Workspace::CQuery&#x27; has no member named &#x27;id&#x27;
  576 |         render_workspace_at_box(monitor, State::workspaceState()-&gt;query().id(ws_id).run(), time, ws_layout.box);
      |                                                                           ^~
../src/layout/grid.cpp:578:25: error: &#x27;overview_layout&#x27; was not declared in this scope; did you mean &#x27;build_overview_layout&#x27;?
  578 |     if (const auto it = overview_layout.find(start_workspace-&gt;m_id);
      |                         ^~~~~~~~~~~~~~~
      |                         build_overview_layout
../src/layout/grid.cpp:578:63: error: &#x27;Workspace::WorkspaceID Workspace::CHLWorkspace::m_id&#x27; is private within this context
  578 |     if (const auto it = overview_layout.find(start_workspace-&gt;m_id);
      |                                                               ^~~~
/nix/store/y170zlrbg29i7pa7f6dgx0xq07gh4s53-hyprland-0.57.2-dev/include/hyprland/src/workspace/HLWorkspace.hpp:90:38: note: declared private here
   90 |         WorkspaceID                  m_id;
      |                                      ^~~~
../src/layout/grid.cpp:586:22: error: &#x27;bool Workspace::CHLWorkspace::m_visible&#x27; is private within this context
  586 |     start_workspace-&gt;m_visible = true;
      |                      ^~~~~~~~~
/nix/store/y170zlrbg29i7pa7f6dgx0xq07gh4s53-hyprland-0.57.2-dev/include/hyprland/src/workspace/HLWorkspace.hpp:87:38: note: declared private here
   87 |         bool                         m_visible    = false;
      |                                      ^~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

nordend
<pre>TEST CASE:  xcursor: every shape is in the Adwaita theme

/build/source/tests/xcursor_test.cpp:52: MESSAGE: no Adwaita cursor theme on this system: skipped

===============================================================================
[doctest] test cases:   1078 |   1077 passed | 1 failed | 2 skipped
[doctest] assertions: 275140 | 275139 passed | 1 failed |
[doctest] Status: FAILURE!

0% tests passed, 1 tests failed out of 1

Total Test time (real) =  42.75 sec

The following tests FAILED:
	  1 - nordend-tests (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/test.util
cd /build/source/build &amp;&amp; /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/bin/ctest
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/mml53apiixii625y8z1pag1w4kqld45w-hyprutils-0.14.5-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ImgBorderPassElement.hpp:12:7: note: because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   12 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/y170zlrbg29i7pa7f6dgx0xq07gh4s53-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/y170zlrbg29i7pa7f6dgx0xq07gh4s53-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:96: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:82: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:139: all] Error 2</pre>

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/dcixvkx17wlndlk7iivv5gfcn8xymikj-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/dcixvkx17wlndlk7iivv5gfcn8xymikj-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/dcixvkx17wlndlk7iivv5gfcn8xymikj-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/dcixvkx17wlndlk7iivv5gfcn8xymikj-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/dcixvkx17wlndlk7iivv5gfcn8xymikj-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/dcixvkx17wlndlk7iivv5gfcn8xymikj-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/dcixvkx17wlndlk7iivv5gfcn8xymikj-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/dcixvkx17wlndlk7iivv5gfcn8xymikj-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/dcixvkx17wlndlk7iivv5gfcn8xymikj-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/iknn42k63vb7a5850bapnr5gjqls6jr5-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it</pre>

hyprlandPlugins.hyprgrass
<pre>g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/qxsbcanldr52450pianr2xwwiwifaik7-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/sj81xnk39px0wc8vsfh738h8xbqgj06p-glm-1.0.3/include -I/nix/store/6fmf3zp29i595vshfv10qln56m2ypww8-pixman-0.46.4/include/pixman-1 -I/nix/store/nrwgv1g018z9bcfp5sknc77b2lxhx7q1-libinput-1.33.1-dev/include -I/nix/store/1cm311091j9jd7s02cd0nis25bh14d5f-wayland-1.26.0-dev/include -I/nix/store/ajb5jc7xrvmcdrb8md9363m6dxxw86pc-libxkbcommon-1.13.2-dev/include -I/nix/store/4cg2jn7bmkvp428ijpv1lqkgq65rsrqd-libdrm-2.4.134-dev/include -I/nix/store/4cg2jn7bmkvp428ijpv1lqkgq65rsrqd-libdrm-2.4.134-dev/include/libdrm -I/nix/store/wdh45mcrr9xzsc57nw2illzfs7gc1nsf-lua-5.5.1/include -I/nix/store/y170zlrbg29i7pa7f6dgx0xq07gh4s53-hyprland-0.57.2-dev/include -I/nix/store/y170zlrbg29i7pa7f6dgx0xq07gh4s53-hyprland-0.57.2-dev/include/hyprland/protocols -I/nix/store/y170zlrbg29i7pa7f6dgx0xq07gh4s53-hyprland-0.57.2-dev/include/hyprland -I/nix/store/y170zlrbg29i7pa7f6dgx0xq07gh4s53-hyprland-0.57.2-dev/include/hyprland/src -I/nix/store/06i0aqpz94s7anasfrb8ipw68cl1vdz3-aquamarine-0.16.0-dev/include -I/nix/store/mml53apiixii625y8z1pag1w4kqld45w-hyprutils-0.14.5-dev/include -I/nix/store/27sxzpfx0sd6wap02p88mval3gxsw0fd-cairo-1.18.6-dev/include/cairo -I/nix/store/rsxvwpwwxxhip6q3iinn8lsm95a2gakr-freetype-2.14.3-dev/include/freetype2 -I/nix/store/rsxvwpwwxxhip6q3iinn8lsm95a2gakr-freetype-2.14.3-dev/include -I/nix/store/hazspm9p76963vw707q5wcfdzw6lnn49-libxcb-1.17.0-dev/include -I/nix/store/zmn26f53mcqvrfdwyxxd0in4mrxbsi0j-glib-2.90.1-dev/include -I/nix/store/zmn26f53mcqvrfdwyxxd0in4mrxbsi0j-glib-2.90.1-dev/include/glib-2.0 -I/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/glib-2.0/include -I/nix/store/kgcibnpa95ncbyc4cl1bw0vqg07jcdpa-hyprcursor-0.1.14-dev/include -I/nix/store/0dda73w4f1k44hn464pjzp336qjsfalj-hyprgraphics-0.8.0-dev/include -I/nix/store/5zrxwz45hc7gra0l419lp0yqyp1yxj0d-libglvnd-1.7.0-dev/include -I/nix/store/czvmizvjnzf9fkpbr1k76z883zqczcpf-pango-1.58.2-dev/include/pango-1.0 -I/nix/store/csj1ninrv2m10k5lnr3i5889cp4gch6q-harfbuzz-14.5.1-dev/include/harfbuzz -I/nix/store/935jgvz9kzifcj26hxxsgyhq7wfaipj7-hyprlang-0.6.8-dev/include -I/nix/store/2knn0a64zcyymhrwb5x5m4hqdna8ac08-libxcb-errors-1.0.1-dev/include -I/nix/store/csqi9lsywq7ivizj32kgrp1nsn1w049s-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/GestureManager.cpp.o -MF src/libhyprgrass.so.p/GestureManager.cpp.o.d -o src/libhyprgrass.so.p/GestureManager.cpp.o -c ../src/GestureManager.cpp
In file included from ../src/GestureManager.cpp:1:
../src/GestureManager.hpp:16:10: fatal error: hyprland/src/managers/KeybindManager.hpp: No such file or directory
   16 | #include &lt;hyprland/src/managers/KeybindManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[7/15] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[8/15] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
FAILED: [code=1] src/gestures/libgestures.a.p/Gestures.cpp.o
g++ -Isrc/gestures/libgestures.a.p -Isrc/gestures -I../src/gestures -I/nix/store/qxsbcanldr52450pianr2xwwiwifaik7-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/sj81xnk39px0wc8vsfh738h8xbqgj06p-glm-1.0.3/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -MD -MQ src/gestures/libgestures.a.p/Gestures.cpp.o -MF src/gestures/libgestures.a.p/Gestures.cpp.o.d -o src/gestures/libgestures.a.p/Gestures.cpp.o -c ../src/gestures/Gestures.cpp
In file included from ../src/gestures/Gestures.cpp:2:
../src/gestures/Actions.hpp:143:10: error: &#x27;bool PinchAction::exceeds_tolerance(const wf::touch::gesture_state_t&amp;)&#x27; marked &#x27;override&#x27;, but does not override
  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
[9/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
ninja: build stopped: subcommand failed.</pre>
