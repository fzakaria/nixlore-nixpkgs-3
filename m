From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audio muted every time the headphone jack is plugged in with the Mac Mini 7,1
Date: Mon, 07 Dec 2015 20:58:13 +0000
Message-ID: <11540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11540
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed NixOS unstable (16.03) on my Mac Mini 7,1 and have the following probem with it.

First I thought my audio output jack isn't working at all, after some fiddling around I realized it must be a software problem. (Intel Corporation Haswell-ULT HD Audio Controller [8086:0a0c])
If I fully pushed my headphones into the jack I didn't hear any sound at all. 
By coincidence I discovered that if the jack is not fully inserted I get the desired output on my headphones.
After some more fiddling around with the alsamixer I saw that whenever I fully insert my headphones, the Speaker and the Master of my PCH device and the master of the PulseAudio will be automatically muted and that there is no audio on my headphones with muted Speaker.
I got it working by disabling PulseAudio (don't know if that is needed at all), setting the volume level of my Speaker to 0 (So nothing comes out of my internal speaker in addition to my headphones) and unmuting all others and setting the volume levels appropriately.
The remaining issue I have is, that every time I unplug and plug in again, either the Speaker or the headphones are muted and Master is muted too or set to 0 volume.
I also disabled Auto-Mute but that doesn't seem to change aynthing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11540
