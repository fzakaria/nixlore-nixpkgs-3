From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: 1.0.8 -> 1.0.12
Date: Tue, 18 Jun 2019 08:42:00 +0000
Message-ID: <62280.c503007843@nixpkgs.nixlore.dev>
In-Reply-To: <62280@nixpkgs.nixlore.dev>
References: <62280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62280#issuecomment-503007843
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting errors with both the old and the new version. The app just crashes immediately:

```
$ xournalpp

** (xournalpp:11246): WARNING **: 11:40:43.380: Failed to load "colornames.ini" (/root/.xournalpp/colornames.ini): No such file or directory


** (xournalpp:11246): WARNING **: 11:40:43.407: configfile does not exist /root/.xournalpp/settings.xml

ALSA lib pcm_dsnoop.c:638:(snd_pcm_dsnoop_open) unable to open slave
ALSA lib pcm_dmix.c:1108:(snd_pcm_dmix_open) unable to open slave
ALSA lib pcm.c:2635:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2635:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2635:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_dmix.c:1108:(snd_pcm_dmix_open) unable to open slave
ALSA lib pulse.c:243:(pulse_connect) PulseAudio: Unable to connect: Connection refused

ALSA lib pulse.c:243:(pulse_connect) PulseAudio: Unable to connect: Connection refused

Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
**
Gtk:ERROR:gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Adwaita (gtk-icon-theme-error-quark, 0)

** (xournalpp:11246): WARNING **: 11:40:43.489: [Crash Handler] Crashed with signal 6

** (xournalpp:11246): WARNING **: 11:40:43.489: [Crash Handler] Wrote crash log to: /root/.xournalpp/errorlogs/errorlog.20190618-114043.log

** (xournalpp:11246): WARNING **: 11:40:43.688: Trying to emergency save the current open document…

** (xournalpp:11246): WARNING **: 11:40:43.689: Successfully saved document to "/root/.xournalpp/emergencysave.xopp"
```
