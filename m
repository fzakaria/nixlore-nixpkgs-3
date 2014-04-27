From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pulseaudio: Update from 4.0 to 5.0"
Date: Sun, 27 Apr 2014 13:22:55 +0000
Message-ID: <2421.c41496404@nixpkgs.nixlore.dev>
In-Reply-To: <2421@nixpkgs.nixlore.dev>
References: <2421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2421#issuecomment-41496404
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an excerpt from the 200KB logged in one minute:

```
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     module-stream-restore.id = "sink-input-by-application-name:ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Requested tlength=92,88 ms, minreq=23,22 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 399,82 ms = 100,00 ms + 2*99,93 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Freeing input 6225 "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Created input 6226 "ALSA Playback" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo with sample spec s16le 2ch 44100Hz and channel map front-left,front-right
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     media.name = "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.name = "ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.version = "28"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.id = "18389"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     module-stream-restore.id = "sink-input-by-application-name:ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Requested tlength=92,88 ms, minreq=23,22 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 399,82 ms = 100,00 ms + 2*99,93 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c: Trying to change sample rate
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source.c: Cannot update rate, SOURCE_IS_RUNNING, will keep using 44100 Hz
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] remap.c: Using generic matrix remapping
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c: Created output 3883 "Ausschlagsserkennung" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo.monitor with sample spec float32le 1ch 25Hz and channel map mono
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     media.name = "Ausschlagsserkennung"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.name = "PulseAudio-Lautstärkeregler"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     native-protocol.version = "29"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.id = "org.PulseAudio.pavucontrol"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.icon_name = "audio-card"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.version = "2.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.id = "20989"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.binary = "pavucontrol"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     module-stream-restore.id = "source-output-by-application-id:org.PulseAudio.pavucontrol"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 179,95 ms = 80,00 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c: Freeing output 3883 "Ausschlagsserkennung"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Freeing input 6226 "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Created input 6227 "ALSA Playback" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo with sample spec s16le 2ch 44100Hz and channel map front-left,front-right
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     media.name = "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.name = "ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.version = "28"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.id = "18389"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     module-stream-restore.id = "sink-input-by-application-name:ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Requested tlength=92,88 ms, minreq=23,22 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 399,82 ms = 100,00 ms + 2*99,93 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Freeing input 6227 "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Created input 6228 "ALSA Playback" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo with sample spec s16le 2ch 44100Hz and channel map front-left,front-right
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     media.name = "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.name = "ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.version = "28"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.id = "18389"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     module-stream-restore.id = "sink-input-by-application-name:ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Requested tlength=92,88 ms, minreq=23,22 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 399,82 ms = 100,00 ms + 2*99,93 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c: Trying to change sample rate
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source.c: Cannot update rate, SOURCE_IS_RUNNING, will keep using 44100 Hz
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] remap.c: Using generic matrix remapping
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c: Created output 3884 "Ausschlagsserkennung" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo.monitor with sample spec float32le 1ch 25Hz and channel map mono
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     media.name = "Ausschlagsserkennung"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.name = "PulseAudio-Lautstärkeregler"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     native-protocol.version = "29"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.id = "org.PulseAudio.pavucontrol"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.icon_name = "audio-card"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.version = "2.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.id = "20989"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.binary = "pavucontrol"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c:     module-stream-restore.id = "source-output-by-application-id:org.PulseAudio.pavucontrol"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 179,95 ms = 80,00 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] source-output.c: Freeing output 3884 "Ausschlagsserkennung"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Freeing input 6228 "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Created input 6229 "ALSA Playback" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo with sample spec s16le 2ch 44100Hz and channel map front-left,front-right
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     media.name = "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.name = "ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.version = "28"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.id = "18389"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     module-stream-restore.id = "sink-input-by-application-name:ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Requested tlength=92,88 ms, minreq=23,22 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 399,82 ms = 100,00 ms + 2*99,93 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Freeing input 6229 "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Created input 6230 "ALSA Playback" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo with sample spec s16le 2ch 44100Hz and channel map front-left,front-right
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     media.name = "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.name = "ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.version = "28"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.id = "18389"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     module-stream-restore.id = "sink-input-by-application-name:ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Requested tlength=92,88 ms, minreq=23,22 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 399,82 ms = 100,00 ms + 2*99,93 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Freeing input 6230 "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Created input 6231 "ALSA Playback" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo with sample spec s16le 2ch 44100Hz and channel map front-left,front-right
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     media.name = "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.name = "ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.version = "28"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.id = "18389"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     module-stream-restore.id = "sink-input-by-application-name:ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Requested tlength=92,88 ms, minreq=23,22 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 399,82 ms = 100,00 ms + 2*99,93 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Freeing input 6231 "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Created input 6232 "ALSA Playback" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo with sample spec s16le 2ch 44100Hz and channel map front-left,front-right
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     media.name = "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.name = "ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.version = "28"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.id = "18389"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     module-stream-restore.id = "sink-input-by-application-name:ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Requested tlength=92,88 ms, minreq=23,22 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 399,82 ms = 100,00 ms + 2*99,93 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Freeing input 6232 "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Created input 6233 "ALSA Playback" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo with sample spec s16le 2ch 44100Hz and channel map front-left,front-right
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     media.name = "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.name = "ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.version = "28"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.id = "18389"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     window.x11.display = ":0.0"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.machine_id = "51bb29cf67ce420abaa9a69176c2aee1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.session_id = "1"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     module-stream-restore.id = "sink-input-by-application-name:ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Requested tlength=92,88 ms, minreq=23,22 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] protocol-native.c: Final latency 399,82 ms = 100,00 ms + 2*99,93 ms + 99,95 ms
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Freeing input 6233 "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c: Created input 6234 "ALSA Playback" on alsa_output.usb-Logitech_Logitech_USB_Headset-00-Headset.analog-stereo with sample spec s16le 2ch 44100Hz and channel map front-left,front-right
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     media.name = "ALSA Playback"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.name = "ALSA plug-in [chromium]"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.peer = "UNIX socket client"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     native-protocol.version = "28"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.id = "18389"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.user = "aristid"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.host = "euphemus"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.process.binary = "chromium"
Apr 27 15:05:52 euphemus pulseaudio[21024]: [pulseaudio] sink-input.c:     application.language = "de_DE.UTF-8"
``
```
