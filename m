From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add MuseScore 1.3.
Date: Fri, 12 Sep 2014 13:20:43 +0000
Message-ID: <4049.c55402068@nixpkgs.nixlore.dev>
In-Reply-To: <4049@nixpkgs.nixlore.dev>
References: <4049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4049#issuecomment-55402068
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed qt in my user profile and tried the command:
```
$ env -i DISPLAY=$DISPLAY QT_PLUGIN_PATH=$HOME/.nix-profile/lib/qt4/plugins $HOME/.nix-profile ./result/bin/mscore 
env: /home/goibhniu/.nix-profile: Permission denied
$ env -i DISPLAY=$DISPLAY QT_PLUGIN_PATH=$HOME/.nix-profile/lib/qt4/plugins ./result/bin/mscore
ALSA lib pcm.c:2282:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2282:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2282:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_route.c:947:(find_matching_chmap) Found no matching channel map
ALSA lib pulse.c:243:(pulse_connect) PulseAudio: Unable to connect: Connection refused

ALSA lib pulse.c:243:(pulse_connect) PulseAudio: Unable to connect: Connection refused

Can't open  "//.local/share/data/MusE/MuseScore/cookies.txt"  to read cookies 
Error: Unable to import qt.core: no such extension
Error: Unable to import qt.gui: no such extension
Error: Unable to import qt.xml: no such extension
Error: Unable to import qt.network: no such extension
Error: Unable to import qt.uitools: no such extension
cannot create session file <//.local/share/data/MusE/MuseScore/session>
preferences.checkUpdateStartup: 168
lastupdate: 12.09.2014 15:16:49.100
cannot create session file <//.local/share/data/MusE/MuseScore/session>
Can't open  "//.local/share/data/MusE/MuseScore/cookies.txt"  to save cookies
```
Maybe you have some other qt libs installed in your user profile?
