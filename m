From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: speechd comes without alsa or pulse support
Date: Wed, 25 Oct 2017 17:56:15 +0000
Message-ID: <30801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30801
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
speechd doesnt output any sound.


### Steps to reproduce
nix-env -iA nixos.speechd
spd-say hello


## Technical details

.nix-profile/lib/speech-dispatcher contains
spd_libao.la  spd_libao.so  spd_oss.la  spd_oss.so

/run/user/1000/speech-dispatcher/log/speech-dispatcher.log contains
```
[Wed Oct 25 19:13:14 2017 : 595885] speechd:   Speech Dispatcher Logging to file /run/user/1000/speech-dispatcher/log//speech-dispatcher.log
[Wed Oct 25 19:13:14 2017 : 596234] speechd:  Configuration has been read from "/home/mcd/.config/speech-dispatcher/speechd.conf"
[Wed Oct 25 19:13:14 2017 : 596398] speechd:  Initializing output module pico with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_pico and configuration /home/mcd/.config/speech-dispatcher/modules/pico.conf
[Wed Oct 25 19:13:14 2017 : 596425] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//pico.log
[Wed Oct 25 19:13:14 2017 : 597166] speechd:  Module pico loaded.
[Wed Oct 25 19:13:14 2017 : 629490] speechd:  Module pico started successfully with message: 
---------------
pico: Initialized successfully.
---------------

[Wed Oct 25 19:13:14 2017 : 630214] speechd:  Error: Module reported error in request from speechd (code 3xx): 300-Opening sound device failed. Reason: Cannot open plugin alsa. error: file not found. 
300 UNKNOWN ERROR
.
[Wed Oct 25 19:13:14 2017 : 630246] speechd: ERROR: Can't initialize audio in output module, see reason above.
[Wed Oct 25 19:13:14 2017 : 630367] speechd:  Initializing output module cicero with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_cicero and configuration /home/mcd/.config/speech-dispatcher/modules/cicero.conf
[Wed Oct 25 19:13:14 2017 : 630394] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//cicero.log
[Wed Oct 25 19:13:14 2017 : 631144] speechd:  Module cicero loaded.
[Wed Oct 25 19:13:14 2017 : 643158] speechd:  Module cicero started successfully with message: 
---------------
Cicero initialized successfully.
---------------

[Wed Oct 25 19:13:14 2017 : 643972] speechd:  Error: Module reported error in request from speechd (code 3xx): 300-Opening sound device failed. Reason: Cannot open plugin alsa. error: file not found. 
300 UNKNOWN ERROR
.
[Wed Oct 25 19:13:14 2017 : 644033] speechd: ERROR: Can't initialize audio in output module, see reason above.
[Wed Oct 25 19:13:14 2017 : 644170] speechd:  Initializing output module festival with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_festival and configuration /home/mcd/.config/speech-dispatcher/modules/festival.conf
[Wed Oct 25 19:13:14 2017 : 644196] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//festival.log
[Wed Oct 25 19:13:14 2017 : 644910] speechd:  Module festival loaded.
[Wed Oct 25 19:13:14 2017 : 656094] speechd: ERROR: Module festival failed to initialize. Reason: 
---------------
Communicating with Festival through a socket. Can't connect to Festival server. Check your configuration in etc/speechd-modules/festival.conf for the specified host and port and check if Festival is really running there, e.g. with telnet. Please see documentation for more info.
---------------

[Wed Oct 25 19:13:14 2017 : 656177] speechd:  Initializing output module dummy with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_dummy and configuration /home/mcd/.config/speech-dispatcher/modules/dummy.conf
[Wed Oct 25 19:13:14 2017 : 656205] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//dummy.log
[Wed Oct 25 19:13:14 2017 : 656701] speechd:  Module dummy loaded.
[Wed Oct 25 19:13:14 2017 : 661919] speechd:  Module dummy started successfully with message: 
---------------
Everything ok so far.
---------------

[Wed Oct 25 19:13:14 2017 : 662376] speechd:  Error: Module reported error in request from speechd (code 3xx): 300-Opening sound device failed. Reason: Cannot open plugin alsa. error: file not found. 
300 UNKNOWN ERROR
.
[Wed Oct 25 19:13:14 2017 : 662395] speechd: ERROR: Can't initialize audio in output module, see reason above.
[Wed Oct 25 19:13:14 2017 : 662490] speechd:  Initializing output module generic with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_generic and configuration /home/mcd/.config/speech-dispatcher/modules/generic.conf
[Wed Oct 25 19:13:14 2017 : 662506] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//generic.log
[Wed Oct 25 19:13:14 2017 : 662997] speechd:  Module generic loaded.
[Wed Oct 25 19:13:14 2017 : 668373] speechd:  Module generic started successfully with message: 
---------------
Everything ok so far.
---------------

[Wed Oct 25 19:13:14 2017 : 668725] speechd:  Error: Module reported error in request from speechd (code 3xx): 300-Opening sound device failed. Reason: Cannot open plugin alsa. error: file not found. 
300 UNKNOWN ERROR
.
[Wed Oct 25 19:13:14 2017 : 668740] speechd: ERROR: Can't initialize audio in output module, see reason above.
[Wed Oct 25 19:13:14 2017 : 668793] speechd:   Speech Dispatcher Logging to file /run/user/1000/speech-dispatcher/log//speech-dispatcher.log
[Wed Oct 25 19:13:14 2017 : 668814] speechd: Error [speechd.c:665]:No speech output modules were loaded - aborting...
[Wed Oct 25 19:13:15 2017 : 691850] speechd:   Speech Dispatcher Logging to file /run/user/1000/speech-dispatcher/log//speech-dispatcher.log
[Wed Oct 25 19:13:15 2017 : 692209] speechd:  Configuration has been read from "/home/mcd/.config/speech-dispatcher/speechd.conf"
[Wed Oct 25 19:13:15 2017 : 692374] speechd:  Initializing output module pico with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_pico and configuration /home/mcd/.config/speech-dispatcher/modules/pico.conf
[Wed Oct 25 19:13:15 2017 : 692401] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//pico.log
[Wed Oct 25 19:13:15 2017 : 693106] speechd:  Module pico loaded.
[Wed Oct 25 19:13:15 2017 : 725722] speechd:  Module pico started successfully with message: 
---------------
pico: Initialized successfully.
---------------

[Wed Oct 25 19:13:15 2017 : 726558] speechd:  Error: Module reported error in request from speechd (code 3xx): 300-Opening sound device failed. Reason: Cannot open plugin alsa. error: file not found. 
300 UNKNOWN ERROR
.
[Wed Oct 25 19:13:15 2017 : 726586] speechd: ERROR: Can't initialize audio in output module, see reason above.
[Wed Oct 25 19:13:15 2017 : 726730] speechd:  Initializing output module cicero with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_cicero and configuration /home/mcd/.config/speech-dispatcher/modules/cicero.conf
[Wed Oct 25 19:13:15 2017 : 726756] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//cicero.log
[Wed Oct 25 19:13:15 2017 : 727554] speechd:  Module cicero loaded.
[Wed Oct 25 19:13:15 2017 : 736966] speechd:  Module cicero started successfully with message: 
---------------
Cicero initialized successfully.
---------------

[Wed Oct 25 19:13:15 2017 : 737373] speechd:  Error: Module reported error in request from speechd (code 3xx): 300-Opening sound device failed. Reason: Cannot open plugin alsa. error: file not found. 
300 UNKNOWN ERROR
.
[Wed Oct 25 19:13:15 2017 : 737390] speechd: ERROR: Can't initialize audio in output module, see reason above.
[Wed Oct 25 19:13:15 2017 : 737468] speechd:  Initializing output module festival with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_festival and configuration /home/mcd/.config/speech-dispatcher/modules/festival.conf
[Wed Oct 25 19:13:15 2017 : 737482] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//festival.log
[Wed Oct 25 19:13:15 2017 : 737891] speechd:  Module festival loaded.
[Wed Oct 25 19:13:15 2017 : 743349] speechd: ERROR: Module festival failed to initialize. Reason: 
---------------
Communicating with Festival through a socket. Can't connect to Festival server. Check your configuration in etc/speechd-modules/festival.conf for the specified host and port and check if Festival is really running there, e.g. with telnet. Please see documentation for more info.
---------------

[Wed Oct 25 19:13:15 2017 : 743421] speechd:  Initializing output module dummy with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_dummy and configuration /home/mcd/.config/speech-dispatcher/modules/dummy.conf
[Wed Oct 25 19:13:15 2017 : 743435] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//dummy.log
[Wed Oct 25 19:13:15 2017 : 743865] speechd:  Module dummy loaded.
[Wed Oct 25 19:13:15 2017 : 748612] speechd:  Module dummy started successfully with message: 
---------------
Everything ok so far.
---------------

[Wed Oct 25 19:13:15 2017 : 748972] speechd:  Error: Module reported error in request from speechd (code 3xx): 300-Opening sound device failed. Reason: Cannot open plugin alsa. error: file not found. 
300 UNKNOWN ERROR
.
[Wed Oct 25 19:13:15 2017 : 748988] speechd: ERROR: Can't initialize audio in output module, see reason above.
[Wed Oct 25 19:13:15 2017 : 749089] speechd:  Initializing output module generic with binary /nix/store/zyrp1xai1j0hqvk3q17244z6aj22q92w-speech-dispatcher-0.8.5/lib/speech-dispatcher-modules/sd_generic and configuration /home/mcd/.config/speech-dispatcher/modules/generic.conf
[Wed Oct 25 19:13:15 2017 : 749104] speechd:   Output module is logging to file /run/user/1000/speech-dispatcher/log//generic.log
[Wed Oct 25 19:13:15 2017 : 749534] speechd:  Module generic loaded.
[Wed Oct 25 19:13:15 2017 : 754421] speechd:  Module generic started successfully with message: 
---------------
Everything ok so far.
---------------

[Wed Oct 25 19:13:15 2017 : 754796] speechd:  Error: Module reported error in request from speechd (code 3xx): 300-Opening sound device failed. Reason: Cannot open plugin alsa. error: file not found. 
300 UNKNOWN ERROR
.
[Wed Oct 25 19:13:15 2017 : 754818] speechd: ERROR: Can't initialize audio in output module, see reason above.
[Wed Oct 25 19:13:15 2017 : 754871] speechd:   Speech Dispatcher Logging to file /run/user/1000/speech-dispatcher/log//speech-dispatcher.log
[Wed Oct 25 19:13:15 2017 : 754891] speechd: Error [speechd.c:665]:No speech output modules were loaded - aborting...
```
seems like it should contain libalsa.so or so, too.


* System: 17.03.1931.8b8977f9ff (Gorilla)

* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1931.8b8977f9ff"
* Sandboxing enabled: build-use-sandbox = false


note: another minor thing is that ~/.config/speech-dispatcher has no write bits set. spd-conf doesnt expect that and u+w should probably added to it

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30801
