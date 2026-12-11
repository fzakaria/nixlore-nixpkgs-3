From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: 2.9.8 -> 2.9.10; rusty-v8: 150.4.0 -> 158.0.0
Date: Fri, 11 Dec 2026 17:14:51 +0000
Message-ID: <600794.c7628492380@nixpkgs.nixlore.dev>
In-Reply-To: <600794@nixpkgs.nixlore.dev>
References: <600794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600794#issuecomment-7628492380
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211171451.X2PNCaGfCVXOVXrYMaEbxEpDjUyDYE8sJAXQk1CLXdA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600794`
Commit: `7bcf6c502001f5902192ea0980f450722a791fef`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- haskellPackages.cut-the-crap

  ❌ 2 packages failed to build:

- aurral
- music-assistant

  ✅ 143 packages built:

- era
- deno
- catt
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- celluloid
- gleam
- kdePackages.kalarm
- gallery-dl
- klipperscreen
- kodiPackages.sendtokodi
- kopuz
- linux-wallpaperengine
- gpodder
- kdePackages.plasmatube
- losange
- clapper
- cliamp
- media-downloader
- hypnotix
- castero
- monophony
- kodi-cli
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- curseradio
- minitube
- mov-cli
- mpvScripts.mpv-playlistmanager
- mpv-handler
- mpvpaper
- mpc-qt
- parabolic
- parrot
- memento
- invidtui
- mkchromecast
- clapper-enhancers
- pipe-viewer
- play-with-mpv
- dmlive
- photoqt
- ff2mpv-go
- persepolis
- mpv
- cplay-ng
- ani-cli
- headlines
- plex-mpv-shim
- jellyfin-mpv-shim
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.mpv
- delfin
- python314Packages.python-mpv-jsonipc
- cine
- pipeline
- python314Packages.yt-dlp
- python314Packages.yark
- ff2mpv
- gonic
- python313Packages.python-mpv-jsonipc
- kikoplay
- pinchflat-ngx
- radiance-vj
- gophertube
- radio-cli
- radioboat
- qmplay2-qt5
- auto-editor
- qmplay2 (qmplay2-qt6)
- qimgv
- qtgreet
- scdl
- lollypop
- gtk-pipe-viewer
- shira
- python314Packages.tubeup
- switchfin
- stremio-linux-shell
- svp
- hydrus
- previewqt
- tplay
- somafm-cli
- liquidsoap
- varia
- spotdl
- video-downloader
- haruna
- tuba
- quartoMinimal
- mealie
- python314Packages.beets-ytimport
- szurubooru.server
- vidcutter
- tinymediamanager
- vimPlugins.ddc-source-file
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto
- tartube
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-filter-matcher_head
- sharedown
- vimPlugins.ddc-fuzzy
- yewtube
- yoinks
- yt-dlp
- youtube-tui
- ytcc
- ytdl-sub
- wtwitch
- vimPlugins.ddc-source-around
- ytfzf
- ytui-music
- ytmdl
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-pum
- python313Packages.mpv
- vimPlugins.ddc-vim
- vrcvideocacher
- vimPlugins.denops-vim
- bluebubbles
- windmill
- ytdownloader
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.yt-dlp
- python313Packages.yark
- python313Packages.beets-ytimport
- python313Packages.tubeup
- simple-live-app
- irori-unwrapped
- tests.home-assistant-components.media_extractor
- quarto
- python314Packages.otter-grader
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- irori
- python313Packages.otter-grader

---

aurral
<pre>Expected: &quot;Stale file handle&quot;
Received: &quot;EMFILE: too many open files, watch &#x27;/build/aurral-test-run-WBTzXV/aurral-watch-throwing-MzuN2s&#x27;&quot;

 ❯ .tests/library/library-watch-process.test.ts:249:12
    247|       watcher.once(&quot;error&quot;, resolve),
    248|     );
    249|     assert.equal(error.message, &quot;Stale file handle&quot;);
       |            ^
    250|     assert.equal(error.code, &quot;ESTALE&quot;);
    251|   },

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[4/4]⎯

 Test Files  2 failed | 401 passed (403)
      Tests  4 failed | 2794 passed (2798)
   Start at  16:11:45
   Duration  648.05s (tests 57%, import 34%, transform 8%, setup 1%)

[ELIFECYCLE] Test failed. See above for more details.</pre>

music-assistant
<pre>            player.update_state(signal_event=False)
            timings.append(time.perf_counter() - start)
        duration = median(timings)
        # target is &lt;500us on a dev machine; assert with generous CI headroom
&gt;       assert duration &lt; 0.005, f&quot;full update_state took {duration * 1e6:.0f}us (median)&quot;
E       AssertionError: full update_state took 5010us (median)
E       assert 0.0050099120126105845 &lt; 0.005

tests/models/test_player_state_updates.py:774: AssertionError
=============================== warnings summary ===============================
tests/providers/msx_bridge/test_party_qr_cover.py::test_stamp_qr_on_cover_composites
  /build/source/tests/providers/msx_bridge/test_party_qr_cover.py:125: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert any(px == (255, 255, 255) for px in list(quadrant.getdata()))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
43 snapshots passed.
=========================== short test summary info ============================
FAILED tests/models/test_player_state_updates.py::TestUpdateStateTiming::test_full_update_is_fast - AssertionError: full update_state took 5010us (median)
====== 1 failed, 13891 passed, 10 skipped, 1 warning in 423.25s (0:07:03) ======</pre>

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- mpc-qt

  ❌ 1 package failed to build:

- switchfin

  ✅ 85 packages built:

- catt
- cliamp
- auto-editor
- ani-cli
- deno
- cplay-ng
- era
- ff2mpv
- dmlive
- gallery-dl
- ff2mpv-go
- gonic
- curseradio
- gophertube
- gleam
- gpodder
- invidtui
- gtk-pipe-viewer
- jellyfin-tui
- jftui
- hydrus
- kodi-cli
- jellytui
- kodiPackages.sendtokodi
- moodle-dl
- mkchromecast
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- mov-cli
- pipe-viewer
- play-with-mpv
- mealie
- pinchflat-ngx
- python313Packages.mpv
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.beets-ytimport
- python313Packages.yark
- python313Packages.yt-dlp
- python313Packages.tubeup
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.mpv
- python314Packages.beets-ytimport
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.otter-grader
- quartoMinimal
- radio-cli
- radioboat
- quarto
- rstudio
- scdl
- shira
- somafm-cli
- rstudioWrapper
- spotdl
- video-downloader
- szurubooru.server
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-fuzzy
- vimPlugins.ddc-source-around
- vimPlugins.ddc-source-file
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.ddc-ui-pum
- vimPlugins.vim-pluto
- vimPlugins.peek-nvim
- wtwitch
- yewtube
- youtube-tui
- yt-dlp
- ytcc
- ytdl-sub
- yoinks
- ytdownloader
- ytmdl
- ytui-music
- ytfzf
- python313Packages.otter-grader

---

switchfin
<pre>make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:183: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/YGValue.cpp.o] Error 1
[  8%] Building C object library/lunasvg/plutovg/CMakeFiles/plutovg.dir/source/plutovg-surface.c.o
[  8%] Building C object library/lunasvg/plutovg/CMakeFiles/plutovg.dir/source/plutovg-ft-math.c.o
[  9%] Building C object library/lunasvg/plutovg/CMakeFiles/plutovg.dir/source/plutovg-ft-raster.c.o
[  9%] Building C object library/lunasvg/plutovg/CMakeFiles/plutovg.dir/source/plutovg-ft-stroker.c.o
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:99: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/YGConfig.cpp.o] Error 1
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:169: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/YGStyle.cpp.o] Error 1
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:85: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/Utils.cpp.o] Error 1
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:127: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/YGLayout.cpp.o] Error 1
1 error generated.
make[2]: *** [library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/build.make:141: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/YGNode.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:400: library/borealis/library/lib/extern/yoga/yoga/CMakeFiles/yogacore.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 10%] Linking C static library libplutovg.a
[ 10%] Built target plutovg
make: *** [Makefile:139: all] Error 2</pre>
