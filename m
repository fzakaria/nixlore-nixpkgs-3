From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openRA: Crash on start
Date: Sun, 15 May 2016 14:54:46 +0000
Message-ID: <15456.c219290357@nixpkgs.nixlore.dev>
In-Reply-To: <15456@nixpkgs.nixlore.dev>
References: <15456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15456#issuecomment-219290357
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try installing and running another application that uses OpenAL and check if the sound works so we can find out if the problem is with OpenAL or openra? For example minetest. I get this by starting a game and breaking some block :

```
$ minetest --verbose > log
$ grep -i -e openal -e audio log
```

```
2016-05-15 11:25:57: INFO[main]: Audio: Initializing...
2016-05-15 11:25:57: INFO[main]: Audio: Vorbis extension NOT present
2016-05-15 11:25:57: INFO[main]: Audio: Initialized: OpenAL 1.1 ALSOFT 1.17.2, using OpenAL Soft
2016-05-15 11:25:57: VERBOSE[main]: OpenALSoundManager::maintain(): 0 playing sounds, 0 sound names loaded
[...]
2016-05-15 11:25:57: INFO[main]: OpenALSoundManager: "main_menu" not found.
2016-05-15 11:25:58: INFO[main]: Audio: Deinitializing...
2016-05-15 11:25:58: INFO[main]: Audio: Deinitialized.
2016-05-15 11:25:58: INFO[main]: Attempting to use OpenAL audio
2016-05-15 11:25:58: INFO[main]: Audio: Initializing...
2016-05-15 11:25:58: INFO[main]: Audio: Vorbis extension NOT present
2016-05-15 11:25:58: INFO[main]: Audio: Initialized: OpenAL 1.1 ALSOFT 1.17.2, using OpenAL Soft
2016-05-15 11:25:59: VERBOSE[main]: OpenALSoundManager::loadSoundData(): Writing temporary file to [/home/user//.minetest/cache/tmp/tmp.ogg]
2016-05-15 11:25:59: INFO[main]: Audio file /home/user//.minetest/cache/tmp/tmp.ogg loaded
[...]
2016-05-15 11:26:00: VERBOSE[main]: OpenALSoundManager::maintain(): 0 playing sounds, 25 sound names loaded
2016-05-15 11:26:00: INFO[main]: OpenALSoundManager: Creating playing sound
2016-05-15 11:26:01: VERBOSE[main]: OpenALSoundManager::maintain(): 1 playing sounds, 25 sound names loaded
2016-05-15 11:26:01: INFO[main]: OpenALSoundManager: Creating playing sound
2016-05-15 11:26:01: VERBOSE[main]: OpenALSoundManager::maintain(): 2 playing sounds, 25 sound names loaded
2016-05-15 11:26:01: VERBOSE[main]: OpenALSoundManager::maintain(): deleting 1 playing sounds
2016-05-15 11:26:01: INFO[main]: OpenALSoundManager: Creating playing sound
2016-05-15 11:26:01: VERBOSE[main]: OpenALSoundManager::maintain(): 2 playing sounds, 25 sound names loaded
2016-05-15 11:26:01: VERBOSE[main]: OpenALSoundManager::maintain(): deleting 1 playing sounds
2016-05-15 11:26:01: INFO[main]: OpenALSoundManager: Creating playing sound
2016-05-15 11:26:01: VERBOSE[main]: OpenALSoundManager::maintain(): 2 playing sounds, 25 sound names loaded
2016-05-15 11:26:01: INFO[main]: OpenALSoundManager: Creating playing sound
2016-05-15 11:26:02: INFO[main]: Audio: Deinitializing...
2016-05-15 11:26:02: INFO[main]: Audio: Deinitialized.
```
