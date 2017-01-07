From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 16.40 -> 16.50
Date: Sat, 07 Jan 2017 08:20:48 +0000
Message-ID: <21502.c271070478@nixpkgs.nixlore.dev>
In-Reply-To: <21502@nixpkgs.nixlore.dev>
References: <21502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21502#issuecomment-271070478
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glxinfo: [http://pastebin.com/vXQBDsAw](http://pastebin.com/vXQBDsAw)
vulkaninfo: [http://pastebin.com/7PfXu5Q9](http://pastebin.com/7PfXu5Q9) (apparently sth. wrong here)
vdpauinfo: [http://pastebin.com/1HydvLx3](http://pastebin.com/1HydvLx3) (here too)
uname -a: `Linux desktop 4.8.7 #1-NixOS SMP Thu Nov 10 15:39:23 UTC 2016 x86_64 GNU/Linux` (`boot.kernelPackages = pkgs.linuxPackages_4_8;`)

For vdpau I did this:
```
$ youtube-dl https://www.youtube.com/watch?v=O2b8Vc5n_L4
$ mpv --hwdec=vdpau NixOS\ als\ Serversystem\ in\ der\ Praxis\ \[Easterhegg\ 2014\]-O2b8Vc5n_L4.mp4
Playing: NixOS als Serversystem in der Praxis [Easterhegg 2014]-O2b8Vc5n_L4.mp4
 (+) Video --vid=1 (*) (h264)
 (+) Audio --aid=1 --alang=und (*) (aac)
Warning: LLVM emitted unknown config register: 0x4
AO: [pulse] 44100Hz stereo 2ch float
Using hardware decoding (vdpau).
VO: [opengl] 854x480 vdpau
AV: 00:00:09 / 00:59:39 (0%) A-V:  0.000
[vo/opengl] Mapping hardware decoded surface failed.
AV: 00:00:09 / 00:59:39 (0%) A-V:  0.000
[vo/opengl] Mapping hardware decoded surface failed.
AV: 00:00:10 / 00:59:39 (0%) A-V:  0.000
[vo/opengl] Mapping hardware decoded surface failed.
[...]
```
So it only works for a few seconds.

All 3 vulkan demos looked fine, no errors in log.
I couldn't find any error logs for Dota2, starting it via `steam steam://run/570
` yielded nothing and via bash failed.
Since I've started both Dota2 and CS:GO via Steam, I guess that works.
