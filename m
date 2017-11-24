From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pidgin: Audio/Voice does not work
Date: Fri, 24 Nov 2017 22:49:21 +0000
Message-ID: <32015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32015
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am unable to use the "media" options for chat, aka voice chat.


I also cannot output audio like sound effects.
If I trigger a sound effect, using the alsa output i get the following error on the debugging console:
`sound: Unable to create GStreamer audiosink.`

Adding the "Voice/Video Settings" plugin, I get the following error running the microphone test:

`(23:38:45) gtkmedia: Unable to find a suitable element for the default audio source.
(23:38:45) gtkmedia: Unable to find a suitable element for the default audio sink.
(Pidgin:13356): GStreamer-CRITICAL **: gst_bin_add_many: assertion 'GST_IS_ELEMENT (element_1)' failed
(Pidgin:13356): GStreamer-CRITICAL **: gst_element_link_many: assertion 'GST_IS_ELEMENT (element_1)' failed
(23:38:45) GLib-GObject: g_object_set: assertion 'G_IS_OBJECT (object)' failed`

Starting the 'Input and Output Settings", there is no device available for selection.


### Steps to reproduce
- Start pidgin
- Go to Tools -> Preferences -> Sound
- Try to get any sound to work
- Go to Tools -> Plugins -> Check Voice/Video Settings
- Go to Tools -> Voice/Video Settings -> Microphone Test
- The micropone does not work
![image](https://user-images.githubusercontent.com/723199/33225103-f22f6c9a-d171-11e7-845d-91673b9e4ee9.png)
- Got to Tools -> Voice/Video Settings -> Input/Output Settings
- No audio devices are selectable
![image](https://user-images.githubusercontent.com/723199/33225100-d9b034c4-d171-11e7-9925-50c0b1b3077c.png)



## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.0, NixOS, 18.03pre120540.b8f7027360 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120540.b8f7027360"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

## Relevant Pulseaudio configuration:
`   hardware.pulseaudio = { 
    enable = true;
    package = pkgs.pulseaudioFull;
    support32Bit = true;
  };  
`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32015
