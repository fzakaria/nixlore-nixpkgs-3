From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2019.05.11 -> 2019.05.20
Date: Thu, 23 May 2019 20:18:57 +0000
Message-ID: <61785.c495369758@nixpkgs.nixlore.dev>
In-Reply-To: <61785@nixpkgs.nixlore.dev>
References: <61785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61785#issuecomment-495369758
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because you used nix-review which made a nix-shell mixing python interpreter versions it causes that error.
If you were to execute just `youtube-dl` outside of that it should work properly.

```
❯ ./result/bin/youtube-dl "https://www.youtube.com/watch?v=O446XppZzXA"                                                                         
[youtube] O446XppZzXA: Downloading webpage
[youtube] O446XppZzXA: Downloading video info webpage
[download] Destination: DíSA - New World Coming - Miss Peregrine's Home For Peculiar Children Trailer song-O446XppZzXA.f243.webm
[download] 100% of 2.19MiB in 00:01
[download] Destination: DíSA - New World Coming - Miss Peregrine's Home For Peculiar Children Trailer song-O446XppZzXA.f251.webm
[download] 100% of 2.75MiB in 00:01
[ffmpeg] Merging formats into "DíSA - New World Coming - Miss Peregrine's Home For Peculiar Children Trailer song-O446XppZzXA.webm"
Deleting original file DíSA - New World Coming - Miss Peregrine's Home For Peculiar Children Trailer song-O446XppZzXA.f243.webm (pass -k to keep)
Deleting original file DíSA - New World Coming - Miss Peregrine's Home For Peculiar Children Trailer song-O446XppZzXA.f251.webm (pass -k to keep)
```
