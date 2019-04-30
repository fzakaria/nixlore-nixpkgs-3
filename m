From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2019.04.24 -> 2019.04.30
Date: Tue, 30 Apr 2019 04:43:48 +0000
Message-ID: <60450.c487819712@nixpkgs.nixlore.dev>
In-Reply-To: <60450@nixpkgs.nixlore.dev>
References: <60450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60450#issuecomment-487819712
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine with:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/xrelkd/nixpkgs/archive/update/youtube-dl.tar.gz"; }) {}; pkgs.youtube-dl)'
```

Seems to work (file opens with `vlc`):
```
$ ./result/bin/youtube-dl https://www.youtube.com/watch?v=dCFfgDrBycM
[youtube] dCFfgDrBycM: Downloading webpage
[youtube] dCFfgDrBycM: Downloading video info webpage
WARNING: Requested formats are incompatible for merge and will be merged into mkv.
[download] Destination: Bowser's Jam (Quad City DJs vs Kondo & Mahito)-dCFfgDrBycM.f136.mp4
[download] 100% of 6.95MiB in 00:00
[download] Destination: Bowser's Jam (Quad City DJs vs Kondo & Mahito)-dCFfgDrBycM.f171.webm
[download] 100% of 3.44MiB in 00:13
[ffmpeg] Merging formats into "Bowser's Jam (Quad City DJs vs Kondo & Mahito)-dCFfgDrBycM.mkv"
Deleting original file Bowser's Jam (Quad City DJs vs Kondo & Mahito)-dCFfgDrBycM.f136.mp4 (pass -k to keep)
Deleting original file Bowser's Jam (Quad City DJs vs Kondo & Mahito)-dCFfgDrBycM.f171.webm (pass -k to keep)
```
