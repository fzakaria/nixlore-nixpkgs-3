From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No audio driver/MIDI devices present in Rosegarden
Date: Sat, 18 Jan 2020 17:59:52 +0000
Message-ID: <77988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77988
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm starting with music/MIDI on Linux/NixOS. I'm trying to use Rosegarden as a MIDI sequencer.

Now my current state is that I have the following components running:
- jack as the audio system (jackdbus)
- fluidsynth
- qfluidsynth
- qjackctl and patchage for audio and MIDI routing

Using `aplaymidi -p 128 midifile.mid` I can play and listen to MIDI files. Using `jack_metro --bpm 92` works as well. So I think bascially MIDI and Jack are working on my system.

My problem is now within Rosegarden. I cannot see any MIDI device within it. I would expect to see fluidsynth as well as my externally connected instrument within the window that opens on "Studio » Manage MIDI devices" but there is nothing. In "MIDI outputs » Available outputs" I only have "[ No port ]" in "MIDI inputs » Available inputs" it's the same. (MIDI Playback and MIDI recording is completely empty.)

But on the command line I see the devices:

```
$ aplaymidi -l
 Port    Client name                      Port name
 14:0    Midi Through                     Midi Through Port-0
 20:0    Grandstage                       Grandstage MIDI 1
128:0    FLUID Synth (24829)              Synth input port (24829:0)
```

I tried to find some setting I have to configure. By that I discovered that in "General Configuration » Sequencer status" I see "No driver", the details are: "No sound driver available: Application compiled
without sound support?"

So it seems to me, that something is wrong with the NixOS package of Rosegarden.
Because of https://github.com/NixOS/nixpkgs/issues/76639 I have rosegarden installed from nixos-unstable (where it seems to be fixed, while this hasn't been fixed in 19.09), while the rest of my system is nixos-19.09.

**To Reproduce**
1. Setup jack via /etc/nixos/configuration.nix
2. Setup fluidsynth by starting it
3. Run rosegarden

`/etc/nixos/configuration.nix`:

```
  [...]

  environment.systemPackages = with pkgs; [
    [...]  fluidsynth soundfont-fluid vmpk unstable.rosegarden hydrogen qsynth qjackctl patchage musescore [...]
  ];

  [...]

  # Enable sound.
  sound.enable = true;
  hardware.pulseaudio = {
    enable = true;
    package = pkgs.pulseaudio.override { jackaudioSupport = true; };
  };
  hardware.bluetooth.enable = true;
  services.jack = {
    jackd.enable = true;
    alsa.enable = false;
    loopback = {
      enable = true;
      dmixConfig = ''
        period_size 2048
      '';
    };
  };

  [...]
```

**Expected behavior**
- See Rosegarden in `qjackctl`
- See MIDI devices in Rosegarden
- Being able to play audio and MIDI in Rosegarden

**Screenshots**
![MIDI_sequencing_unavailable](https://user-images.githubusercontent.com/2042030/72668158-142dc900-3a24-11ea-99fd-a467455499a8.png)

I would not expect to get this message. According to `lsmod` the kernel module is loaded.

![NoMIDIdevices](https://user-images.githubusercontent.com/2042030/72668163-2c9de380-3a24-11ea-981e-1ba28dd9e194.png)

I would expect to see fluidsynth here as a MIDI device.

![SequencerNoDriver](https://user-images.githubusercontent.com/2042030/72668172-3e7f8680-3a24-11ea-824f-4ce7e275a892.png)

I wouldn't expect Rosegarden to be compiled without an audio driver.

![JackGraph](https://user-images.githubusercontent.com/2042030/72668182-522aed00-3a24-11ea-8f40-5dedb002e161.png)

This is the graph qjackctl shows me. I would expect to see Rosegarden here. (Note: keyboard wasn't connected at the moment I took this screenshot.)


**Additional context**
I have asked a similar question on the Rostguarden-user mailing list. Where I felt confirmed, that that's more related to the NixOS package of Rosegarden then to me using it incorrectly.
https://sourceforge.net/p/rosegarden/mailman/message/36894773/

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.95, NixOS, 19.09.1861.eb65d1dae62 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1909.d1265562b4c, unstable-20.03pre209690.c438ce12a85"`
 - channels(matthias): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute:
- rosegarden
module:
```

I guess @lebastr is the NixOS maintainer of Rosegarden

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77988
