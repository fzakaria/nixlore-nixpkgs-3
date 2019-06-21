From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openalSolf, mpv: fix, enable HRTF support
Date: Fri, 21 Jun 2019 18:41:22 +0000
Message-ID: <63628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63628
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

Fixing HRTF (see https://en.wikipedia.org/wiki/Head-related_transfer_function) functionality in `openalSolf` and then enabling it by defeault in `mpv` is the simplest way I found to get proper sound output for media files with more than two channels of audio.

For instance, say you want to properly hear all of the channels of a 5.1 movie while wearing stereo headphones. Applying this patchset makes it magically work in plain simple `mpv` without any hacking with ALSA mapping tables, PulseAudio, jackd, etc.

As a nice bonus, using this also allows to map `mpv` sound output with a HRTF. The default HRTF that comes with `openalSolf` is not particularly awesome, but it works, and it can be easily configured via `~/.alsoftrc` if desired.

# `git log`

- openalSolf: make it search its own $out for data files

  Without those data files HRTF will silently fail to initialize.

  It searches /usr and /usr/local by default but we don't have those paths.
  It also searches XDG_DATA_DIRS but using that requires configuration by the
  user. This patch makes makes it just work.

  How to play with it:

  - Build `mpv` with `openalSoft` support.

  - cat << EOF > ~/.alsoftrc
  [general]
  hrtf = true
  EOF

  - Wear stereo headphones.

  - Play a file with 6 or more channels with `mpv -ao openal $file`, e.g.
    https://archive.org/download/5.1SurroundSoundTestFilesVariousFormatsAACAC3MP4DTSWAV/5.1%20Surround%20Sound%20AAC%20Test.mp4

  - Try `hrtf = false` to hear the difference.

- mpv: enable openal support by default

  See the previous commit.

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.09
- Nix: nix-env (Nix) 2.2.2
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:
```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```
# `nix-env -qaP` diffs

- On x86_64-linux:
  - Updated (189):
    - _90secondportraits
    - airwave
    - alienarena
    - allegro
    - allegro5
    - alure
    - andyetitmoves
    - arx-libertatis
    - assaultcube
    - astromenace
    - atanks
    - attract-mode
    - bino3d
    - blackshades
    - blender
    - cgui
    - csfml
    - curseradio
    - deepin.dde-file-manager
    - deepin.deepin-movie-reborn
    - desmume
    - dhewm3
    - digikam
    - digikam5
    - dolphinEmu
    - dolphinEmuMaster
    - duckmarines
    - dumb
    - dwarf_fortress
    - dwarf-fortress
    - dwarf-fortress-packages.dwarf-fortress_0_43_05
    - dwarf-fortress-packages.dwarf-fortress_0_44_05
    - dwarf-fortress-packages.dwarf-fortress_0_44_09
    - dwarf-fortress-packages.dwarf-fortress_0_44_10
    - dwarf-fortress-packages.dwarf-fortress_0_44_11
    - dwarf-fortress-packages.dwarf-fortress-full
    - dwarf-fortress-packages.dwarf-fortress-original
    - dwarf-fortress-packages.dwarf-therapist
    - EmptyEpsilon
    - endless-sky
    - extremetuxracer
    - ffmpeg-full
    - flightgear
    - freealut
    - freeorion
    - fsuae
    - garden-of-coloured-lights
    - gemrb
    - gnome-mpv
    - gzdoom
    - handbrake
    - higan
    - hydron
    - ioquake3
    - kdeApplications.konquest
    - kdeApplications.libkdegames
    - kodiPlugins.steam-launcher
    - libretro.dolphin
    - libsForQt511.libqtav
    - libsForQt5.libqtav
    - linux-steam-integration
    - liquidsoap
    - liquidwar5
    - love
    - love_0_7
    - love_0_8
    - love_0_9
    - love_11
    - lugaru
    - lutris
    - mars
    - megaglest
    - meguca
    - minetest
    - minetestclient_4
    - mosdepth
    - mpc-qt
    - mpv
    - mpv-with-scripts
    - mrrescue
    - naev
    - nim
    - nrpl
    - olive-editor
    - openal
    - openarena
    - openclonk
    - opendungeons
    - openmw
    - openmw-tes3mp
    - openra
    - openraPackages.engines.bleed
    - openraPackages.engines.playtest
    - openraPackages.mods.ca
    - openraPackages.mods.d2
    - openraPackages.mods.dr
    - openraPackages.mods.gen
    - openraPackages.mods.kknd
    - openraPackages.mods.mw
    - openraPackages.mods.ra2
    - openraPackages.mods.raclassic
    - openraPackages.mods.rv
    - openraPackages.mods.sp
    - openraPackages.mods.ss
    - openraPackages.mods.ura
    - openraPackages.mods.yr
    - openrw
    - openspades
    - orthorobot
    - pipelight
    - playonlinux
    - plex-media-player
    - python27Packages.mpv
    - python27Packages.pydub
    - python37Packages.mpv
    - python37Packages.pydub
    - qtox
    - quake3demo
    - quake3game
    - racer
    - rigsofrods
    - rimshot
    - rpcs3
    - scorched3d
    - sfml
    - sienna
    - simgear
    - slade
    - sladeUnstable
    - solarus
    - solarus-quest-editor
    - soundkonverter
    - speed_dreams
    - spring
    - springLobby
    - steam
    - steamcmd
    - steam-run
    - steam-run-native
    - stuntrally
    - superTux
    - superTuxKart
    - tdesktop
    - tdm
    - tome4
    - torcs
    - toxic
    - trigger
    - ue4demos.black_jack
    - ue4demos.blueprint_examples_demo
    - ue4demos.card_game
    - ue4demos.effects_cave_demo
    - ue4demos.elemental_demo
    - ue4demos.landscape_mountains
    - ue4demos.matinee_demo
    - ue4demos.mobile_temple_demo
    - ue4demos.realistic_rendering
    - ue4demos.reflections_subway
    - ue4demos.scifi_hallway_demo
    - ue4demos.shooter_game
    - ue4demos.strategy_game
    - ue4demos.stylized_demo
    - ue4demos.swing_ninja
    - ue4demos.tappy_chicken
    - ue4demos.vehicle_game
    - ultimatestunts
    - unigine-valley
    - urbanterror
    - ut2004demo
    - utox
    - vapor
    - vbam
    - voxelands
    - warsow
    - warsow-engine
    - warzone2100
    - wine
    - wineFull
    - wine-staging
    - wineStaging
    - winetricks
    - wineWowPackages.full
    - yquake2
    - yquake2-all-games
    - yquake2-ctf
    - yquake2-ground-zero
    - yquake2-the-reckoning
    - zdoom
    - zeroad
- On aarch64-linux:
  - Updated (127):
    - _90secondportraits
    - alienarena
    - allegro
    - allegro5
    - alure
    - arx-libertatis
    - assaultcube
    - astromenace
    - atanks
    - attract-mode
    - bino3d
    - blackshades
    - cgui
    - csfml
    - curseradio
    - deepin.dde-file-manager
    - deepin.deepin-movie-reborn
    - desmume
    - dhewm3
    - digikam
    - digikam5
    - duckmarines
    - dumb
    - EmptyEpsilon
    - endless-sky
    - extremetuxracer
    - ffmpeg-full
    - flightgear
    - freealut
    - freeorion
    - garden-of-coloured-lights
    - gemrb
    - gnome-mpv
    - handbrake
    - higan
    - hydron
    - ioquake3
    - kdeApplications.konquest
    - kdeApplications.libkdegames
    - libretro.dolphin
    - libsForQt511.libqtav
    - libsForQt5.libqtav
    - liquidsoap
    - liquidwar5
    - love
    - love_0_7
    - love_0_8
    - love_0_9
    - love_11
    - lugaru
    - mars
    - megaglest
    - meguca
    - minetest
    - minetestclient_4
    - mosdepth
    - mpc-qt
    - mpv
    - mpv-with-scripts
    - mrrescue
    - naev
    - nim
    - olive-editor
    - openal
    - openarena
    - opendungeons
    - openmw
    - openmw-tes3mp
    - openra
    - openraPackages.engines.bleed
    - openraPackages.engines.playtest
    - openraPackages.mods.ca
    - openraPackages.mods.d2
    - openraPackages.mods.dr
    - openraPackages.mods.gen
    - openraPackages.mods.kknd
    - openraPackages.mods.mw
    - openraPackages.mods.ra2
    - openraPackages.mods.raclassic
    - openraPackages.mods.rv
    - openraPackages.mods.sp
    - openraPackages.mods.ss
    - openraPackages.mods.ura
    - openraPackages.mods.yr
    - openrw
    - openspades
    - orthorobot
    - plex-media-player
    - python27Packages.mpv
    - python27Packages.pydub
    - python37Packages.mpv
    - python37Packages.pydub
    - qtox
    - quake3demo
    - quake3game
    - rimshot
    - scorched3d
    - sfml
    - sienna
    - simgear
    - solarus
    - solarus-quest-editor
    - soundkonverter
    - speed_dreams
    - stuntrally
    - superTux
    - superTuxKart
    - tdesktop
    - torcs
    - toxic
    - trigger
    - ultimatestunts
    - urbanterror
    - utox
    - vapor
    - vbam
    - voxelands
    - warsow
    - warsow-engine
    - warzone2100
    - yquake2
    - yquake2-all-games
    - yquake2-ctf
    - yquake2-ground-zero
    - yquake2-the-reckoning
    - zdoom
    - zeroad
- On x86_64-darwin:
  - Updated (20):
    - curseradio
    - freealut
    - gemrb
    - mpc-qt
    - mpv
    - mpv-with-scripts
    - nim
    - openal
    - openrw
    - openspades
    - plex-media-player
    - python27Packages.mpv
    - python37Packages.mpv
    - qtox
    - sfml
    - yquake2
    - yquake2-all-games
    - yquake2-ctf
    - yquake2-ground-zero
    - yquake2-the-reckoning

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63628
base-commit: ffd9bf7e2929ec94ee3f8f3ec7b0d889eec302b4
