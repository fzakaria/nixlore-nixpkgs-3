From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: 3.5.2 -> 3.5.3
Date: Fri, 01 Jan 2027 22:18:13 +0000
Message-ID: <610139.c8292283477@nixpkgs.nixlore.dev>
In-Reply-To: <610139@nixpkgs.nixlore.dev>
References: <610139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610139#issuecomment-8292283477
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610139 --additional-package tomlplusplus.tests`
Commit: `491342dbfe4f14737434cb70dd7dc78d6ed88538`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- nixl
- python314Packages.nixl

  ❌ 12 packages failed to build:

- hyprlandPlugins.imgborders
- hyprlandPlugins.hyprtasking
- nordend
- hyprlandPlugins.hyprsplit
- python315Packages.amaranth
- python315Packages.yosys
- python315Packages.edalize
- python315Packages.amaranth-boards
- python315Packages.amaranth-soc
- hyprlandPlugins.hyprgrass
- python315Packages.luna-usb
- python315Packages.luna-soc

  ✅ 1 test built:

- tomlplusplus.tests.pkg-config

  ✅ 59 packages built:

- buildbox
- bibata-caelestia
- hyprcursor
- circt
- buildstream
- hyprlandPlugins.hypr-dynamic-cursors
- hyprshot
- in-formant
- grimblast
- hyprland
- mesonlsp
- mcy
- noctalia-greeter
- hyprmoncfg
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hy3
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprspace
- python314Packages.amaranth
- python314Packages.amaranth-soc
- hyprshade
- hyprlandPlugins.borders-plus-plus
- hdrop
- fusesoc
- python314Packages.edalize
- yosys (python314Packages.yosys)
- python314Packages.amaranth-boards
- hyprlandPlugins.hyprbars
- goldendict-ng
- sby
- python314Packages.luna-soc
- slang-format
- slang-server
- python314Packages.luna-usb
- sv-lang
- tomlplusplus
- silice
- umbriel
- luciole
- yosys-ghdl
- vacask
- vimPlugins.slang-server-nvim
- noctalia
- hyprshell
- openroad
- glasgow
- xemu
- xdg-desktop-portal-umbriel
- nwg-panel
- spaghettikart
- prismlauncher-unwrapped
- pineconemc-unwrapped
- librelane
- caelestia-shell
- cynthion (python314Packages.cynthion)
- pineconemc
- prismlauncher
- yosys-bluespec

---

Error logs: `x86_64-linux`

hyprlandPlugins.imgborders
<pre>      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/2jf3zqfx96rhrcxr18bkm4607fs3pxdj-hyprutils-0.14.5-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/ImgBorderPassElement.hpp:12:7: note: because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   12 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/nddcldkq2p8124sa3xwxjqj659qddbq7-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/nddcldkq2p8124sa3xwxjqj659qddbq7-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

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
/nix/store/nddcldkq2p8124sa3xwxjqj659qddbq7-hyprland-0.57.2-dev/include/hyprland/src/workspace/HLWorkspace.hpp:90:38: note: declared private here
   90 |         WorkspaceID                  m_id;
      |                                      ^~~~
../src/layout/grid.cpp:586:22: error: &#x27;bool Workspace::CHLWorkspace::m_visible&#x27; is private within this context
  586 |     start_workspace-&gt;m_visible = true;
      |                      ^~~~~~~~~
/nix/store/nddcldkq2p8124sa3xwxjqj659qddbq7-hyprland-0.57.2-dev/include/hyprland/src/workspace/HLWorkspace.hpp:87:38: note: declared private here
   87 |         bool                         m_visible    = false;
      |                                      ^~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

nordend
<pre>TEST CASE:  xcursor: every shape is in the Adwaita theme

/build/source/tests/xcursor_test.cpp:52: MESSAGE: no Adwaita cursor theme on this system: skipped

===============================================================================
[doctest] test cases:   1078 |   1077 passed | 1 failed | 2 skipped
[doctest] assertions: 275141 | 275140 passed | 1 failed |
[doctest] Status: FAILURE!

0% tests passed, 1 tests failed out of 1

Total Test time (real) =  32.85 sec

The following tests FAILED:
	  1 - nordend-tests (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/test.util
cd /build/source/build &amp;&amp; /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/ctest
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/43khv82ylf3jj5dgv9sbk0hz4mhjvq5y-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/43khv82ylf3jj5dgv9sbk0hz4mhjvq5y-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/43khv82ylf3jj5dgv9sbk0hz4mhjvq5y-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/43khv82ylf3jj5dgv9sbk0hz4mhjvq5y-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/43khv82ylf3jj5dgv9sbk0hz4mhjvq5y-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/43khv82ylf3jj5dgv9sbk0hz4mhjvq5y-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/43khv82ylf3jj5dgv9sbk0hz4mhjvq5y-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/43khv82ylf3jj5dgv9sbk0hz4mhjvq5y-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/43khv82ylf3jj5dgv9sbk0hz4mhjvq5y-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/13dpfmrvdszfrfkb0piiqwngf66wgba3-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it</pre>

python315Packages.yosys
<pre>        Start 178: FindComplementaryPatternVarTest.MuxTreeClockEnableDetection
173/181 Test #175: FindComplementaryPatternVarTest.LeftSubsetOfRight .................................................................   Passed    0.03 sec
        Start 179: FindComplementaryPatternVarTest.AsymmetricPatterns
174/181 Test #176: FindComplementaryPatternVarTest.ThreeVarsAllSame ..................................................................   Passed    0.03 sec
        Start 180: FindComplementaryPatternVarTest.WireOffsetDistinction
175/181 Test #177: FindComplementaryPatternVarTest.PracticalPatternSimplification ....................................................   Passed    0.03 sec
176/181 Test #178: FindComplementaryPatternVarTest.MuxTreeClockEnableDetection .......................................................   Passed    0.03 sec
        Start 181: TechmapLibparseTest.LibertyExpressionSpace
177/181 Test #179: FindComplementaryPatternVarTest.AsymmetricPatterns ................................................................   Passed    0.02 sec
178/181 Test #180: FindComplementaryPatternVarTest.WireOffsetDistinction .............................................................   Passed    0.03 sec
179/181 Test #181: TechmapLibparseTest.LibertyExpressionSpace ........................................................................   Passed    0.03 sec
180/181 Test  #83: KernelRtlilTest.ConstFromStateWidthLimit ..........................................................................   Passed    1.96 sec
181/181 Test  #82: KernelRtlilTest.ConstFromLongLongWidthLimit .......................................................................   Passed    1.97 sec

100% tests passed out of 181

Total Test time (real) =   2.52 sec
FAILED: [code=2] CMakeFiles/test-vanilla /build/source/build/CMakeFiles/test-vanilla
cd /build/source/tests &amp;&amp; /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake -DGENERATOR=Ninja -P /build/source/cmake/WarnNoJobserver.cmake &amp;&amp; make vanilla-test BUILD_DIR=/build/source/build PROGRAM_PREFIX= ABC=/build/source/build/yosys-abc YOSYS=/build/source/build/yosys YOSYS_CONFIG=/build/source/build/yosys-config YOSYS_FILTERLIB=/build/source/build/yosys-filterlib YOSYS_SMTBMC=/build/source/build/yosys-smtbmc YOSYS_WITNESS=/build/source/build/yosys-witness ENABLE_FUNCTIONAL_TESTS=0
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprgrass
<pre>g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/46v7a82flfz8r1l1b64k2skifg2mz92k-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/xj8x1dysycy6981kbqcz7cy6v810078h-glm-1.0.3/include -I/nix/store/2065p1viji8cf219n3d2hlicxqvbgff0-pixman-0.46.4/include/pixman-1 -I/nix/store/6m3dbl2ii5iah5cc74031f1kh1r10n3k-libinput-1.33.1-dev/include -I/nix/store/4g3793qcg3vhyh05idydjs7gv5sn4984-wayland-1.26.0-dev/include -I/nix/store/ms8mi2h52gd5gg67lfmajh5w1zw33ydl-libxkbcommon-1.13.2-dev/include -I/nix/store/9s3wkx3cij6ncczg6dhnz1bakz1jkws0-libdrm-2.4.134-dev/include -I/nix/store/9s3wkx3cij6ncczg6dhnz1bakz1jkws0-libdrm-2.4.134-dev/include/libdrm -I/nix/store/sflb180zwh4345zgc0hqazj5cgys4gic-lua-5.5.1/include -I/nix/store/nddcldkq2p8124sa3xwxjqj659qddbq7-hyprland-0.57.2-dev/include -I/nix/store/nddcldkq2p8124sa3xwxjqj659qddbq7-hyprland-0.57.2-dev/include/hyprland/protocols -I/nix/store/nddcldkq2p8124sa3xwxjqj659qddbq7-hyprland-0.57.2-dev/include/hyprland -I/nix/store/nddcldkq2p8124sa3xwxjqj659qddbq7-hyprland-0.57.2-dev/include/hyprland/src -I/nix/store/2cp1wbv2pyhczb8wbyqrb406691da3xg-aquamarine-0.16.0-dev/include -I/nix/store/2jf3zqfx96rhrcxr18bkm4607fs3pxdj-hyprutils-0.14.5-dev/include -I/nix/store/wi6920jqn39s92l3w16x9kcvl86jp5ib-cairo-1.18.6-dev/include/cairo -I/nix/store/bkdx87ssiip0wdhj5n3cyqcf72wy09z5-freetype-2.15.0-dev/include/freetype2 -I/nix/store/bkdx87ssiip0wdhj5n3cyqcf72wy09z5-freetype-2.15.0-dev/include -I/nix/store/1yr922akj2h7kmlliflnlsd00gfw7c0j-libxcb-1.17.0-dev/include -I/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/include -I/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/include/glib-2.0 -I/nix/store/qkhfkqd718l4xsikhsign59fcqhk11aa-glib-2.90.1/lib/glib-2.0/include -I/nix/store/3bh2ysss5m2jhqn6apghdlvdxqpl7mlw-hyprcursor-0.1.14-dev/include -I/nix/store/q3jz4vmiqsib7c6nhr0scib7msbcizgg-hyprgraphics-0.9.0-dev/include -I/nix/store/pr9x643pip4l4bqyhwi6qpbg59a9dihc-libglvnd-1.7.0-dev/include -I/nix/store/s1ws386h4nxp629f6cvg265vmqj084l1-pango-1.58.2-dev/include/pango-1.0 -I/nix/store/f111krvia7br1r3bhll9xc5f37x3hnwp-harfbuzz-14.5.1-dev/include/harfbuzz -I/nix/store/hp8bg21nldbbfar1m8z1b1f426srvzwl-hyprlang-0.6.8-dev/include -I/nix/store/vqn9jxy9p41yzv0qvhsaqazp48hv9is6-libxcb-errors-1.0.1-dev/include -I/nix/store/1l1l9nd23cnk2y8gm0wbx4vmxksqlyig-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/GestureManager.cpp.o -MF src/libhyprgrass.so.p/GestureManager.cpp.o.d -o src/libhyprgrass.so.p/GestureManager.cpp.o -c ../src/GestureManager.cpp
In file included from ../src/GestureManager.cpp:1:
../src/GestureManager.hpp:16:10: fatal error: hyprland/src/managers/KeybindManager.hpp: No such file or directory
   16 | #include &lt;hyprland/src/managers/KeybindManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[7/15] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
FAILED: [code=1] src/gestures/libgestures.a.p/Gestures.cpp.o
g++ -Isrc/gestures/libgestures.a.p -Isrc/gestures -I../src/gestures -I/nix/store/46v7a82flfz8r1l1b64k2skifg2mz92k-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/xj8x1dysycy6981kbqcz7cy6v810078h-glm-1.0.3/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -MD -MQ src/gestures/libgestures.a.p/Gestures.cpp.o -MF src/gestures/libgestures.a.p/Gestures.cpp.o.d -o src/gestures/libgestures.a.p/Gestures.cpp.o -c ../src/gestures/Gestures.cpp
In file included from ../src/gestures/Gestures.cpp:2:
../src/gestures/Actions.hpp:143:10: error: &#x27;bool PinchAction::exceeds_tolerance(const wf::touch::gesture_state_t&amp;)&#x27; marked &#x27;override&#x27;, but does not override
  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
[8/15] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[9/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
ninja: build stopped: subcommand failed.</pre>
