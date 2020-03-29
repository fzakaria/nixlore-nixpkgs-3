From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix launch
Date: Sun, 29 Mar 2020 05:27:09 +0000
Message-ID: <80005.c605563737@nixpkgs.nixlore.dev>
In-Reply-To: <80005@nixpkgs.nixlore.dev>
References: <80005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80005#issuecomment-605563737
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure what the error was from reading this PR. I plugged in the camera, ran `nix-shell -p zoom-us`, and then `zoom-us` in that shell. The program ran, but video remained black. I tried other programs like VLC, and the camera worked there.

I googled a bit, but found nothing. Searched this repo, found this PR, and tried setting `LD_PRELOAD` in the same `nix-shell`. The video now worked. I then added for myself a derivation that just creates a wrapper around the nixpkgs zoom-us, so now I can use that.

My video was initially rotated in zoom, but not in other applications. Zoom has a setting to rotate the video, so I used that.

I’m not sure what the right course of action is as `LD_PRELOAD` is a pretty unsightly fix, but I’m very glad I found this PR as figuring it out on my own would have taken ages.
