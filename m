From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2: GS plugin failed to open
Date: Mon, 21 May 2018 18:36:02 +0000
Message-ID: <40834.c390743314@nixpkgs.nixlore.dev>
In-Reply-To: <40834@nixpkgs.nixlore.dev>
References: <40834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40834#issuecomment-390743314
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @va1entin!

Thanks for your report. The log window seems to be bugged somehow. It looks like the whole UI does only refresh when the log window does. So it's best to just close it.

First make sure that PCSX2 found all of its plugins. The plugin selection screen should show valid entries for each plugin. If it can't find one it will set it to `null`.

Each game needs different plugin settings. You'll get that error message with some configurations/games (usually when the software renderer would use up to many system resources). Open up the GS plugin settings page and make sure that the correct video card and depending on the game the software or hardware renderer is selected. There are many videos on youtube about this exact error. Here is one that shows it on Windows. It's not that different on NixOS—just play around with the settings. Some games will work with the software renderer, some with the hardware renderer and some on both or with artifacts on one or the other. Each game is different, performance and visual quality will differ depending on the game and your settings.

https://www.youtube.com/watch?v=Y8mPypEW9s8

The PCSX2 Wiki is a good entry point to find common problems and configurations/workarounds for nearly every PS2 game out there. Just don't give up to early, I got every game running with after some time of tweaking… With all of that set, you should be ready to play :)
