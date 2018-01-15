From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wildmidi: Outdated & open issues (CVE-2017-11661, CVE-2017-11662, CVE-2017-11663, CVE-2017-11664)
Date: Mon, 15 Jan 2018 02:14:08 +0000
Message-ID: <33877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33877
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`wildmidi` has not been updated in a while and has a few open potential security issues:

- CVE-2017-11661
  The _WM_SetupMidiEvent function in internal_midi.c:2318 in WildMIDI 0.4.2 can cause a denial of service (invalid memory read and application crash) via a crafted mid file.
- CVE-2017-11662
  The _WM_ParseNewMidi function in f_midi.c in WildMIDI 0.4.2 can cause a denial of service (invalid memory read and application crash) via a crafted mid file.
- CVE-2017-11663
  The _WM_SetupMidiEvent function in internal_midi.c:2315 in WildMIDI 0.4.2 can cause a denial of service (invalid memory read and application crash) via a crafted mid file.
- CVE-2017-11664
  The _WM_SetupMidiEvent function in internal_midi.c:2122 in WildMIDI 0.4.2 can cause a denial of service (invalid memory read and application crash) via a crafted mid file.

The changelogs (https://github.com/Mindwerks/wildmidi/releases) also provide more fixes:

```
What's new in 0.4.2:

    Fixed CVE-2017-11661, CVE-2017-11662, CVE-2017-11663, CVE-2017-11664
    (Bug #175).
    Fixed WildMidi_Open() might read beyond buffer with too short inputs
    (Bug #178).
    Fixed a buffer overflow during playback with malformed midi files
    (Bug #180).
    GUS patch processing changes to meet users expectations (Bug #132).
    Worked around a build failure with newer FreeBSD versions failing to
    retrieve the ONLCR constant (Bug #171).
    Fixed a minor Windows unicode issue (PR #170).
    A few other fixes / clean-ups.

What's new in 0.4.1:

    Fixed bug in handling of the "source" directive in config files.
    Fixed a nasty bug in dBm_pan_volume. Other fixes and clean-ups.
    Build system updates. Install a pkg-config file on supported platforms such as Linux. New android ndk makefile.
    File i/o updates.
    Support for OS/2.
    Support for Nintendo 3DS
    Support for Nintendo Wii
    Support for AmigaOS and its variants like MorphOS and AROS.

What's new in 0.4.0:

This is a major milestone release!

We worked hard over the years to improve WildMIDI by looking at how it is used downstream and working with them to offload their MIDI-related burdens and pushing them to WildMIDI. We've included support for the following MIDI-like formats: HMI, HMP, KAR, MIDI Type 2, MUS and XMI. We've expanded our API to help facilitate error detection, logging and on-the-fly conversion from MIDI-likes to MIDI without having to initialize the library first.



    API change: The library now returns audio data in host-endian format, not little-endian.
    API change: WildMidi_GetVersion() added to the api, along with new numeric version macros in the wildmidi_lib.h header. the dso version is changed from 1 to 2.
    API change: All long or unsigned long type _WM_Info fields changed into strictly 32bit fields (int32_t or uint32_t.)
    API change: WildMidi_OpenBuffer() and WildMidi_GetOutput() changed to accept strictly 32bit size parameters, i.e. uint32_t, instead of unsigned long.
    API change: WildMidi_ConvertToMidi() and WildMidi_ConvertBufferToMidi() added for MIDI-like files to be converted to MIDI.
    API change: WildMidi_SetCvtOption() added to support conversion options.
    API change: WildMidi_SongSeek() added to support Type 2 MIDI files.
    API change: WildMidi_GetLyric() added to support embedded text, such as KAR files.
    API change: WildMidi_GetError() and WildMidi_ClearError() added to cleanly check for, retrieve and clear error messages. They no longer go to stderr.
    Support for loading XMI (XMIDI format) files, thanks Ryan Nunn for releasing his code under the LGPL.
    Support for loading MUS (MUS Id format) files, such as from Doom.
    Support for loading HMP/HMI files, such as from Arena and Daggerfall.
    Support for loading KAR (MIDI with Lyrics) and Type 2 MIDI files.
    Build requires cmake-2.8.11 or newer now.

What's new in 0.3.12:

    Fixed bug in handling of the "source" directive in config files.
    CMake updates from 0.4.x. cmake-2.8.11 or newer is required now.
    Extended OS/2 support to EMX/KLIBC.

What's new in 0.3.11:

    Support for OS/2.

What's new in 0.3.10:

    Build system updates.
    File i/o updates.
    Support for AmigaOS and its variants like MorphOS and AROS.

```

It would be great if we could get either
1. a patched version and/or
1. an updated version :)


CC current maintainers: @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33877
