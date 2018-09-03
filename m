From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Various build fixes
Date: Mon, 03 Sep 2018 18:26:17 +0000
Message-ID: <45967.c418173602@nixpkgs.nixlore.dev>
In-Reply-To: <45967@nixpkgs.nixlore.dev>
References: <45967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45967#issuecomment-418173602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45967&attempt_id=06ce9a0d-99f4-4a79-bccf-c0392e7db1a9)

Attempted: imgcat, photoflow, sayonara

The following builds were skipped because they don't evaluate on x86_64-darwin: valadoc, SkypeExport, amule, xfce4-13.xfce4-mixer

Partial log (click to expand)
```
        ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/69j5d16l94pbnpjaf6ngk0m6a0i9bb7i-gstreamer-1.14.0-dev/include/gstreamer-1.0/gst/gstutils.h:1051:25: note: candidate function not viable: no known conversion from 'NanoSeconds *' (aka 'long long *') to 'gint64 *' (aka 'long *') for 3rd argument
gboolean                gst_element_query_position      (GstElement *element, GstFormat format, gint64 *cur);
                        ^
5 errors generated.
make[2]: *** [src/Components/Engine/CMakeFiles/say_comp_engine.dir/build.make:76: src/Components/Engine/CMakeFiles/say_comp_engine.dir/AbstractPipeline.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3289: src/Components/Engine/CMakeFiles/say_comp_engine.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/n6w6b411v02jx5vjfvwzbpk0y3q0vgy1-sayonara-player-1.1.1-git1-20180828.drv' failed with exit code 2
error: build of '/nix/store/n6w6b411v02jx5vjfvwzbpk0y3q0vgy1-sayonara-player-1.1.1-git1-20180828.drv', '/nix/store/qsg0mmm0ggfcsjzpgfv0i8ybb4bm66lf-photoflow-unstable-2018-08-28.drv' failed
```
