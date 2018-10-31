From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums-lv2: init at 0.3.0
Date: Wed, 31 Oct 2018 17:35:30 +0000
Message-ID: <48896.c434779723@nixpkgs.nixlore.dev>
In-Reply-To: <48896@nixpkgs.nixlore.dev>
References: <48896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48896#issuecomment-434779723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48896&attempt_id=38ea0c52-107c-4f4d-8873-685b1e7f25ad)

Attempted: avldrums-lv2

Partial log (click to expand)
```
    lv2ttl/avldrums.gui.in >> build/avldrums.ttl
gcc -Ifluidsynth -I fluidsynth/fluidsynth -DHAVE_CONFIG_H -D DEFAULT_SOUNDFONT=\"\" -Wall -g -Wno-unused-function -DHAVE_LV2_1_8 -msse -msse2 -mfpmath=sse -ffast-math -fomit-frame-pointer -O3 -fno-finite-math-only -DNDEBUG -DVERSION="\"\"" `pkg-config --cflags lv2 glib-2.0` -fPIC -fvisibility=hidden  -std=c99 \
  -o build/avldrums.so src/avldrums.c fluidsynth/src/fluid_midi.c fluidsynth/src/fluid_adsr_env.c fluidsynth/src/fluid_chorus.c fluidsynth/src/fluid_iir_filter.c fluidsynth/src/fluid_lfo.c fluidsynth/src/fluid_rev.c fluidsynth/src/fluid_rvoice.c fluidsynth/src/fluid_rvoice_dsp.c fluidsynth/src/fluid_rvoice_event.c fluidsynth/src/fluid_rvoice_mixer.c fluidsynth/src/fluid_defsfont.c fluidsynth/src/fluid_chan.c fluidsynth/src/fluid_event.c fluidsynth/src/fluid_gen.c fluidsynth/src/fluid_mod.c fluidsynth/src/fluid_synth.c fluidsynth/src/fluid_tuning.c fluidsynth/src/fluid_voice.c fluidsynth/src/fluid_conv.c fluidsynth/src/fluid_hash.c fluidsynth/src/fluid_list.c fluidsynth/src/fluid_ringbuffer.c fluidsynth/src/fluid_settings.c fluidsynth/src/fluid_sys.c \
  -shared -Wl,-Bstatic -Wl,-Bdynamic -Wl,--as-needed -pthread  -lm `pkg-config  --libs glib-2.0`
gcc: error: unrecognized command line option '-msse'; did you mean '-fdse'?
gcc: error: unrecognized command line option '-msse2'
gcc: error: unrecognized command line option '-mfpmath=sse'
make: *** [Makefile:267: build/avldrums.so] Error 1
builder for '/nix/store/fjgx49gnga879y8v14gpsga4ryf4p1hd-avldrums.lv2-0.3.0.drv' failed with exit code 2
error: build of '/nix/store/fjgx49gnga879y8v14gpsga4ryf4p1hd-avldrums.lv2-0.3.0.drv' failed
```
