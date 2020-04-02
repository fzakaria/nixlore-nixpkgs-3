From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Thu, 02 Apr 2020 12:22:37 +0000
Message-ID: <82308.rc402270306@nixpkgs.nixlore.dev>
In-Reply-To: <82308.rc401949576@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.rc401949576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r402270306
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    patchShebangs build-linux.sh
> +    substituteInPlace src/common/SurgeStorage.cpp --replace "/usr/share/Surge" "$out/share/surge"
> +    cat src/common/SurgeStorage.cpp
> +  '';
> +
> +  buildPhase = ''
> +      ./build-linux.sh build
> +    '';

@baconpaul Thanks, that sure helps!
I found out that at least one issue is that it can't find it's WAV's, since it's not running from the build dir: NixOS installs every program in it's own dir. 
 
@puzzlewolf I also tried a bit more to get it working, and will give up for now.
I'll push your changes asap.

For completeness sake, here's the errors I get:

When I run `` Surge-Headless > surge.txt `` I get this:
```
Surge Error
Wavetable Import Error
Unable to open file 'test-data/wav/Wavetable.wav'
Surge Error
Wavetable Import Error
Unable to open file 'test-data/wav/05_BELL.WAV'
Surge Error
Wavetable Import Error
Unable to open file 'test-data/wav/pluckalgo.wav'
```
Here's surge.txt:
```


surge-headless is our regtest engine for the synth engine excluding the UI
Run 'surge-headless --help' for options.


~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Surge-Headless is a Catch v2.9.2 host application.
Run with -? for options

-------------------------------------------------------------------------------
Unison Absolute and Relative
  Wavetable Oscillator
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:110
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:66: FAILED:
  REQUIRE( surge->loadPatchByPath( pn, -1, "Test" ) )
with expansion:
  false

-------------------------------------------------------------------------------
Unison Absolute and Relative
  Window Oscillator
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:116
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:66: FAILED:
  REQUIRE( surge->loadPatchByPath( pn, -1, "Test" ) )
with expansion:
  false

-------------------------------------------------------------------------------
Unison Absolute and Relative
  Classic Oscillator
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:122
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:66: FAILED:
  REQUIRE( surge->loadPatchByPath( pn, -1, "Test" ) )
with expansion:
  false

-------------------------------------------------------------------------------
Unison Absolute and Relative
  SH Oscillator
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:128
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:66: FAILED:
  REQUIRE( surge->loadPatchByPath( pn, -1, "Test" ) )
with expansion:
  false

-------------------------------------------------------------------------------
Unison at Sample Rates
  Wavetable Oscillator
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:211
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:139: FAILED:
  REQUIRE( surge->loadPatchByPath( pn, -1, "Test" ) )
with expansion:
  false
with message:
  Wavetable test at 44100

-------------------------------------------------------------------------------
Unison at Sample Rates
  Window Oscillator
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:226
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:139: FAILED:
  REQUIRE( surge->loadPatchByPath( pn, -1, "Test" ) )
with expansion:
  false
with message:
  Window test at 44100

-------------------------------------------------------------------------------
Unison at Sample Rates
  Classic Oscillator
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:239
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:139: FAILED:
  REQUIRE( surge->loadPatchByPath( pn, -1, "Test" ) )
with expansion:
  false
with message:
  Classic test at 44100

-------------------------------------------------------------------------------
Unison at Sample Rates
  SH Oscillator
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:252
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsDSP.cpp:139: FAILED:
  REQUIRE( surge->loadPatchByPath( pn, -1, "Test" ) )
with expansion:
  false
with message:
  SH test at 44100

-------------------------------------------------------------------------------
We can read a collection of wavetables
  Wavetable.wav
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:31
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:35: FAILED:
  REQUIRE( wt->size == 2048 )
with expansion:
  1024 (0x400) == 2048 (0x800)

-------------------------------------------------------------------------------
We can read a collection of wavetables
  05_BELL.WAV
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:40
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:44: FAILED:
  REQUIRE( wt->size == 2048 )
with expansion:
  1024 (0x400) == 2048 (0x800)

-------------------------------------------------------------------------------
We can read a collection of wavetables
  pluckalgo.wav
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:49
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:53: FAILED:
  REQUIRE( wt->size == 2048 )
with expansion:
  1024 (0x400) == 2048 (0x800)

-------------------------------------------------------------------------------
DAW Streaming and Unstreaming
  SCL State Saves
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:178
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:188: FAILED:
  REQUIRE( !surgeSrc->storage.isStandardTuning )
with expansion:
  false

-------------------------------------------------------------------------------
DAW Streaming and Unstreaming
  Save and Restore KBM
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:203
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:214: FAILED:
  REQUIRE( !surgeSrc->storage.isStandardMapping )
with expansion:
  false

-------------------------------------------------------------------------------
Stream WaveTable Names
  Name Restored for Old Patch
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:239
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:243: FAILED:
  REQUIRE( surge->loadPatchByPath( "test-data/patches/Church.fxp", -1, "Test" ) )
with expansion:
  false

-------------------------------------------------------------------------------
Load Patches with Embedded KBM
  Check Restore
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:342
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:347: FAILED:
  REQUIRE( !surge->storage.isStandardTuning )
with expansion:
  false

-------------------------------------------------------------------------------
IDs are Stable
  Compare IDs
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:396
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsIO.cpp:450: FAILED:
  REQUIRE( nameIdMap.find( sn ) != nameIdMap.end() )
with expansion:
  {?} != {?}
with messages:
  Comparing current surge with test-data/param-ids-1.6.5.txt
  Comparing volume_FX1 with id 0

-------------------------------------------------------------------------------
Channel Split Routes on Channel
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsMIDI.cpp:16
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsMIDI.cpp:20: FAILED:
  REQUIRE( surge->loadPatchByPath( "test-data/patches/ChannelSplit-Sin-2OctaveB.fxp", -1, "Test" ) )
with expansion:
  false

-------------------------------------------------------------------------------
Retune Surge to .scl files
  Zeus 22
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:32
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:37: FAILED:
  REQUIRE( n2f(surge->storage.scaleConstantNote()+s.count) == surge->storage.scaleConstantPitch()*2 )
with expansion:
  32.0f == 64.0f

-------------------------------------------------------------------------------
Retune Surge to .scl files
  6 exact
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:42
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:47: FAILED:
  REQUIRE( n2f(surge->storage.scaleConstantNote()+s.count) == surge->storage.scaleConstantPitch()*2 )
with expansion:
  32.0f == 64.0f

-------------------------------------------------------------------------------
Notes at Appropriate Frequencies
  Zeus 22
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:92
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:101: FAILED:
  REQUIRE( fDouble == Approx( 261.63 * 2 ).margin( .1 ) )
with expansion:
  261.6314697266 == Approx( 523.26 )

-------------------------------------------------------------------------------
Notes at Appropriate Frequencies
  6 exact
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:105
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:115: FAILED:
  REQUIRE( fDouble == Approx( 261.63 * 2 ).margin( .1 ) )
with expansion:
  261.6314697266 == Approx( 523.26 )

-------------------------------------------------------------------------------
KBM File Parsing
  Parse A440 File
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:141
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:144: FAILED:
  REQUIRE( k.name == "test-data/scl/mapping-a440-constant.kbm" )
with expansion:
  ""
  ==
  "test-data/scl/mapping-a440-constant.kbm"

-------------------------------------------------------------------------------
KBM File Parsing
  Parse 7 to 12 mapping File
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:158
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:161: FAILED:
  REQUIRE( k.name == "test-data/scl/mapping-a442-7-to-12.kbm" )
with expansion:
  ""
  ==
  "test-data/scl/mapping-a442-7-to-12.kbm"

-------------------------------------------------------------------------------
KBM File Remaps Center
  Marvel 12 unmapped
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:184
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:194: FAILED:
  REQUIRE( f69 == Approx( 448.2 ).margin( .1 ) )
with expansion:
  439.9971618652 == Approx( 448.2 )

-------------------------------------------------------------------------------
KBM File Remaps Center
  And remap to 440
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:200
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:212: FAILED:
  REQUIRE( unmapped[2]/440.0 == Approx( unmapped[0] / f60 ).margin(.001) )
with expansion:
  nan == Approx( 0.0 )

-------------------------------------------------------------------------------
Non-uniform keyboard mapping
  7 Note Scale
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:315
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:328: FAILED:
  REQUIRE( ! k.isStandardMapping )
with expansion:
  false

-------------------------------------------------------------------------------
Non-uniform keyboard mapping
  7 Note Scale with Tuning Centers
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:348
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:352: FAILED:
  REQUIRE( ! k261.isStandardMapping )
with expansion:
  false

-------------------------------------------------------------------------------
Zero Size Maps
  Note 61
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:380
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:387: FAILED:
  REQUIRE( !k61.isStandardMapping )
with expansion:
  false

-------------------------------------------------------------------------------
Zero Size Maps
  Note 69
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:397
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:405: FAILED:
  REQUIRE( !k69.isStandardMapping )
with expansion:
  false

-------------------------------------------------------------------------------
Zero Size Maps
  Note 69 with Tuning
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:415
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:422: FAILED:
  REQUIRE( f69std != Approx( 440.0 ).margin( 0.1 ) )
with expansion:
  439.9971618652 != Approx( 440.0 )

-------------------------------------------------------------------------------
An Octave is an Octave
  22 note scale OSC Octave
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:506
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:510: FAILED:
  REQUIRE( s.count == 22 )
with expansion:
  0 == 22

-------------------------------------------------------------------------------
An Octave is an Octave
  22 note scale Scene Octave
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:524
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:528: FAILED:
  REQUIRE( s.count == 22 )
with expansion:
  0 == 22

-------------------------------------------------------------------------------
An Octave is an Octave
  6 note scale OSC Octave
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:542
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:546: FAILED:
  REQUIRE( s.count == 6 )
with expansion:
  0 == 6

-------------------------------------------------------------------------------
An Octave is an Octave
  6 note scale Scene Octave
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:560
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:564: FAILED:
  REQUIRE( s.count == 6 )
with expansion:
  0 == 6

-------------------------------------------------------------------------------
Non-Monotonic Tunings
  SCL Non-monotonicity
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:582
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:602: FAILED:
  REQUIRE( straight[i] == Approx( shuffle[indices[i]] ).margin( 0.1 ) )
with expansion:
  277.17709f == Approx( 293.6653137207 )
with message:
  Comparing index 1 with 2

-------------------------------------------------------------------------------
Non-Monotonic Tunings
  KBM Non-monotonicity
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:606
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:623: FAILED:
  REQUIRE( straight[i] == Approx( shuffle[indices[i]] ).margin( 0.1 ) )
with expansion:
  277.17709f == Approx( 293.6653137207 )
with message:
  Comparing index 1 with 2

-------------------------------------------------------------------------------
Mapping below and outside of count
  A bit below
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:630
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:638: FAILED:
  REQUIRE( surge->storage.table_pitch[54+256] == Approx( 259.6 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  22.62742f == Approx( 31.7522486425 )

-------------------------------------------------------------------------------
Mapping below and outside of count
  Twelve below
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:645
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:653: FAILED:
  REQUIRE( surge->storage.table_pitch[48+256] == Approx( 100.0 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  16.0f == Approx( 12.2312205865 )

-------------------------------------------------------------------------------
Mapping below and outside of count
  A lot below
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:660
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:668: FAILED:
  REQUIRE( surge->storage.table_pitch[42+256] == Approx( 100.0 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  11.31371f == Approx( 12.2312205865 )

-------------------------------------------------------------------------------
Mapping below and outside of count
  Twelve above
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:675
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:683: FAILED:
  REQUIRE( surge->storage.table_pitch[72+256] == Approx( 500.0 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  64.0f == Approx( 61.1561029324 )

-------------------------------------------------------------------------------
Mapping below and outside of count
  A lot above
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:690
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:698: FAILED:
  REQUIRE( surge->storage.table_pitch[80+256] == Approx( 1000.0 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  101.59369f == Approx( 122.3122058647 )

-------------------------------------------------------------------------------
Mapping below and outside of count
  A bit below with 6ns
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:705
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:716: FAILED:
  REQUIRE( surge->storage.table_pitch[54+256] == Approx( 259.6 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  22.62742f == Approx( 31.7522486425 )

-------------------------------------------------------------------------------
Mapping below and outside of count
  A lot below witn 6ns
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:723
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:734: FAILED:
  REQUIRE( surge->storage.table_pitch[42+256] == Approx( 100.0 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  11.31371f == Approx( 12.2312205865 )

-------------------------------------------------------------------------------
Mapping below and outside of count
  A lot above with 6ns
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:741
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:752: FAILED:
  REQUIRE( surge->storage.table_pitch[80+256] == Approx( 1000.0 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  101.59369f == Approx( 122.3122058647 )

-------------------------------------------------------------------------------
Mapping below and outside of count
  A lot below witn ED3-17
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:759
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:770: FAILED:
  REQUIRE( surge->storage.table_pitch[42+256] == Approx( 100.0 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  11.31371f == Approx( 12.2312205865 )

-------------------------------------------------------------------------------
Mapping below and outside of count
  A lot above with ED3-17
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:777
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:788: FAILED:
  REQUIRE( surge->storage.table_pitch[80+256] == Approx( 1000.0 / 8.175798915 ).margin( 1e-4 ) )
with expansion:
  101.59369f == Approx( 122.3122058647 )

-------------------------------------------------------------------------------
Ignoring Tuning Tables are Correct
  Ignoring in retuned compares with untuned
-------------------------------------------------------------------------------
/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:893
...............................................................................

/tmp/nix-build-surge-1.6.6.drv-0/source/src/headless/UnitTestsTUN.cpp:904: FAILED:
  REQUIRE( surge->storage.note_to_pitch(e) != surgeTuned->storage.note_to_pitch(e) )
with expansion:
  1508701.0f != 1508701.0f
with message:
  Testing condition reported in #1545

===============================================================================
test cases:     28 |     10 passed | 18 failed
assertions: 475918 | 475871 passed | 47 failed
```
