From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio: no sound on USB-speaker until reconnecting USB-speaker
Date: Sun, 24 Feb 2019 19:36:22 +0000
Message-ID: <56297.c466809031@nixpkgs.nixlore.dev>
In-Reply-To: <56297@nixpkgs.nixlore.dev>
References: <56297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56297#issuecomment-466809031
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've found the solution:

- Since version 11.0/11.1, pulseaudio prefers USB/bluetooth devices over internal sound cards.
  (https://www.freedesktop.org/wiki/Software/PulseAudio/Notes/11.0/)
- pulseaudio thinks that my external USB-volume-buttons are an audio output device, and erroneously  uses it as default output.
- To test this, I would recommend to (temporarily) disable the card via pacmd or pavucontrol:
  - `pacmd list-cards` to get a list of all cards
  - `pacmd set-card-profile alsa_card.usb-Elite_Silicon_USB_Audio_Device-00 off` (or similar) to disable a card
  - or `pavucontrol` as GUI: *Playback -> Built-in Audio Analog Stereo*; or *Configuration -> USB Audio Device -> Off*

- So, disable this "card" permanently, use configuration.nix:

      hardware.pulseaudio.extraConfig = ''
          set-card-profile alsa_card.usb-Elite_Silicon_USB_Audio_Device-00 off
      '';
