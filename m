From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FOSS music trackers packaging effort
Date: Thu, 05 Mar 2020 10:49:03 +0000
Message-ID: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently took an interest in the world of tracker music and discovered that there are _a lot_ of FOSS trackers, but that packages for them are scattered across distros (Debian has quite a lot though).

So i decided to package all of them for NixOS :D

This issue tracks ~my~our packaging effort. Suggestions are welcome!

In no particolar order (name - {**R**epology, **H**omepage, pull request #} - additional details):

* [x] `milkytracker` - was already in nixpkgs
  * [ ] add a .desktop file and an icon
* [x] `klystrack` - was already in nixpkgs
  * [ ] can't open files, needs update to master (maybe ask the dev for a release? Done. Release coming soon:tm:)
* [x] `schismtracker` - was already in nixpkgs
  * [ ] add a .desktop file and an icon
* [x] `pt2-clone` {[R](https://repology.org/project/pt2-clone/information) [H](https://16-bits.org/pt2.php) #80611}
  * [ ] add a .desktop file and an icon
  * [x] fix darwin https://hydra.nixos.org/build/114789300/nixlog/2/tail
* [x] `ft2-clone` {[R](https://repology.org/project/fasttracker2/information) [H](https://16-bits.org/ft2.php) #80612}
  * [ ] add a .desktop file and an icon
  * [x] fix [darwin](https://github.com/NixOS/nixpkgs/pull/102338#issuecomment-720084655): #108167
* [x] `goattracker` {[R](https://repology.org/project/goattracker/information) [H](https://cadaver.github.io/tools.html) #81025}
* [x] `gtultra` {[R](https://repology.org/project/gtultra/information) [H](https://github.com/jpage8580/GTUltra) #325277}
* [x] `bambootracker` {[R](https://repology.org/project/bambootracker/information) [H](https://github.com/rerrahkr/BambooTracker) #81840}
* [x] `soundtracker` {[R](https://repology.org/project/soundtracker/information) [H](http://www.soundtracker.org/) #82057}
* [x] `hivelytracker` {[R](https://repology.org/project/hivelytracker/information) [H](http://www.hivelytracker.co.uk/) #95797}
  * [ ] unbreak darwin (relevant comments in the init pr)
* [x] `cheesecutter` {[R](https://repology.org/project/cheesecutter/information) [H](https://github.com/theyamo/CheeseCutter) #82666} - ~waiting for #69144~
  * [ ] add a .desktop file and an icon
  * [x] Fix macOS build #97939
* [x] `littlegptracker` {[R](https://repology.org/project/littlegptracker/information) [H](http://www.littlegptracker.com) #91766} - official source at Mdashdotdashn's github
  * [x] fix darwin: https://github.com/NixOS/nixpkgs/pull/91766#issuecomment-688751821
  * [this fork](https://github.com/djdiskmachine/LittleGPTracker) has a more active maintainer
    * [ ] https://github.com/djdiskmachine/LittleGPTracker/issues/71
* [x]  `ptcollab` {- [H](https://yuxshao.github.io/ptcollab/) [#101446](https://github.com/NixOS/nixpkgs/pull/101446)}
* [x] `picoloop` {[R](https://repology.org/project/picoloop/information) [H](https://github.com/yoyz/picoloop) -}
  * [ ] needs a maintainer
* [x] `furnace` {[R](https://repology.org/project/furnace/information) [H](https://github.com/tildearrow/furnace) #158229}
* [ ] `tiatracker` {[R](https://repology.org/project/tiatracker/information) [H](https://bitbucket.org/kylearan/tiatracker/src/master/) #158645}
  * [ ] [tiatracker+ fork](https://bitbucket.org/rushjet1/tiatracker/) (what is the canonical alphanumeric name? tiatracker-plus? tiatrackerplus?)
* [ ] `zytrax` {[R](https://repology.org/project/zytrax/information) [H](http://zytrax.org/) -}
* [ ] `tutka` {[R](https://repology.org/project/tutka/information) [H](https://www.nongnu.org/tutka/) -}
* [ ] `buzztrax` {[R](https://repology.org/project/buzztrax/information) [H](https://buzztrax.org/) -}
* [ ] `protrekkr` {[R](https://repology.org/project/protrekkr/information) [H](https://github.com/falkTX/protrekkr) -} [a fork](https://pbat.ch/proj/protrekkr/), [another fork](https://github.com/hitchhikr/protrekkr)
* [ ] `tektracker`/`ttrk` {[R](https://repology.org/project/ttrk/information) [H](http://vektor.ca/audio/ttrk/) -} [fork](https://github.com/fundamental/ttrk), `attrk` is another fork
* [ ] `attrk` {- [H](http://www.lumanmagnum.net/physics/attrk/) -}
* [ ] `xybrid` {[R](https://repology.org/project/xybrid/information) [H](https://gitlab.com/zetaPRIME/xybrid/) -}
* [ ] `neil` (`-tracker`/`-sequencer`) {- [H](https://sites.google.com/site/neilsequencer/) -}
* [ ] `jacker` {[R](https://repology.org/project/jacker/information) [H](https://hg.sr.ht/~duangle/paniq_legacy/browse/default/jacker) -} [fork1](https://github.com/grejppi/jacker-fork) [fork2](https://github.com/harryhaaren/jacker)
* [ ] `cheesetracker` {[R](https://repology.org/project/cheesetracker/information) [H](http://cheesetracker.sourceforge.net/) -}
* [ ] Some stuff [here](https://www.ibiblio.org/pub/Linux/apps/sound/players/!INDEX.html) and [here](http://ftp.modland.com/pub/software/trackers/Linux/) maybe, like `funktrackergold`
* [ ] `shaketracker`? https://sourceforge.net/projects/cheesetronic/files/, http://www.shaltev.org/mvs/programming.html
* [ ] `adlibtracker2`? {[R](https://repology.org/project/adlibtracker2/information) [H](http://adlibtracker.net/) -}
* [ ] `frinika` {[R](https://repology.org/project/frinika/information) [H](http://www.frinika.com/) -}
* [ ] `radium` {[R](https://repology.org/project/radium/information) [H](http://users.notam02.no/~kjetism/radium/) -}
* [ ] `aldrin` {[R](https://repology.org/project/aldrin/information) [H](https://sourceforge.net/projects/aldrin/) -}
* [ ] `aube` {- [H](http://www.metadecks.org/software/aube/index.html) -}
* [ ] `maube` {- [H](http://www.vergenet.net/~conrad/maube/) -}
* [ ] `fmcomposer` {- [H](http://fmcomposer.org) -}
* [ ] `chibitracker` {- [H](https://sourceforge.net/projects/chibitracker.berlios/) -} [archived original homepage](https://web.archive.org/web/20120510050829/http://chibitracker.berlios.de/) [fork](https://github.com/reduz/chibitracker)
* [ ] `psytexx` {- [H](https://sourceforge.net/projects/psytexx/) -}
* [ ] `kmiditracker` https://web.archive.org/web/20080724082500/http://www.monasteriomono.org/programs/kmiditracker/
* [ ] `synergy-miditracker` {- [H](http://miditracker.org/) -}
* [ ] `fltracker` {- [H](http://fltracker.sourceforge.net/) -}
* [ ] `snestracker` {- [H](https://github.com/bazzinotti/snestracker) -}
* [ ] `1tracker` {- [H](http://shiru.untergrund.net/software.shtml) -}
* [ ] `bintracker` {- [H](https://bintracker.org/) -}
* [ ] `playerpro` {- [H](https://sourceforge.net/projects/playerpro/) -}
* [ ] `propulse` {- [H](https://github.com/hukkax/Propulse) -}
* [ ] `snibbetracker` {- [H](https://github.com/lundstroem/snibbetracker) -}
* [ ] `plebtracker` {- [H](https://github.com/danfrz/PLEBTracker) -}
* [ ] `psycle`/`qpsycle` {- [H](http://psycle.sourceforge.net/) -} https://psycle.fandom.com/wiki/Contributing_code#You_have_a_unix-based_OS
* [ ] `cobratracker` {- [H](https://github.com/kaadmy/cobratracker) -} [python3 fork](https://github.com/sonejostudios/cobratracker)
* [ ] `kunquat` {- [H](http://kunquat.org/) -}
* [ ] `tgtracker`/`tonal-glyph-tracker` {- [H](https://gitlab.com/tonal-glyph/tgtracker) -}
* [ ] `zeetracker` {- [H](https://github.com/DyzLecticus/Zeesoft/tree/master/ZeeTracker) -}
* [ ] `bassoontracker` {- [H](https://github.com/steffest/bassoontracker) -} js, but with no dependencies!
* [ ] `soundbox` {- [H](https://github.com/mbitsnbites/soundbox) -} js, but no dependencies!
* [ ] `teqqer` {- [H](https://github.com/fps/teqqer) -}
* [ ] `vht`/`valhalla-tracker`/`vahatraker` {- [H](https://github.com/rdybka/vht) -}
* [ ] `miditrk` {- [H](https://sourceforge.net/projects/miditrk/) -}
* [ ] `madtracker3` {- [H](https://github.com/MadTracker-FOSS/MadTracker3) -}
* [ ] `med` {- [H](https://github.com/suhr/med) -} the name "med" conflicts, use another
* [ ] `lebac` {- [H](https://github.com/qguv/lebac) -}
* [ ] `arkostracker` {- [H](http://www.julien-nevo.com/arkostracker/) -} plans to open source soon
* [ ]  `exotracker` {- [H](https://gitlab.com/exotracker/exotracker-cpp) -}
* [ ] `nesicide`/`qt-famitracker` {- [H](https://knob.phreneticappsllc.com/nesicide/) -}
* [ ] `prototracker` {- [H](https://github.com/kometbomb/prototracker) -}
* [ ] `prototracker-modular` {- [H](https://github.com/kometbomb/prototracker-modular) -}
* [ ] `prototracker-opll` {- [H](https://github.com/kometbomb/prototracker-opll) -}
* [x] ~~`beast` {[R](https://repology.org/project/beast/information) [H](https://beast.testbit.eu/) -} (not really a tracker, but still) was already in nixpkgs~~ removed due to difficulties in packaging the new electron interface

##### Related stuff which we could maybe package

* [ ] [adplug/adplay](https://adplug.github.io/)
* [ ] [resid](http://www.zimmers.net/anonftp/pub/cbm/crossplatform/emulators/resid/index.html)
* [ ] [MDAL](https://utz82.github.io/MDAL/)
* [ ] [oscilloscoper](https://github.com/kometbomb/oscilloscoper)
* [ ] it2play, ahx2play, ft2play: https://github.com/8bitbubsy?tab=repositories

There are definitely historical, long unmaintained, no longer used trackers in this list that probably belong to a NUR. Still, it'd be nice to have as much as possible in nixpkgs.

##### Resources

* http://battleofthebits.org/lyceum/View/tracker#Linux
* https://woolyss.com/tracking.php.html
* https://woolyss.com/tracking-trackers.php
* https://trackerbase.blogspot.com
* https://wiki.thingsandstuff.org/Tracker

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81815
