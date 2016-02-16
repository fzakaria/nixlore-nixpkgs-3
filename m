From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WideVine is missing even though it's enabled
Date: Tue, 16 Feb 2016 01:41:33 +0000
Message-ID: <12840.c184469649@nixpkgs.nixlore.dev>
In-Reply-To: <12840@nixpkgs.nixlore.dev>
References: <12840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12840#issuecomment-184469649
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is related to the lack of expansion of `$widevine`.

Here are the flags under three conditions:
1. `nixos-unstable` + your fixes: https://gist.githubusercontent.com/anonymous/b2d726fd9450cc943d50/raw/a376614af92ee87308438672ed81c623894bc93c/master-flash-nowidevine.flags (note that `$widevine` isn't expanded)
2. `nixos-unstable` + my hacked fix (with your original change but w/o your fix): https://gist.githubusercontent.com/anonymous/b2d726fd9450cc943d50/raw/a376614af92ee87308438672ed81c623894bc93c/nixos-unstable-myfix-flash-widevine.flags (note that `$widevine` IS expanded)
3. `nixos-unstable` (same as the original #12710): https://gist.githubusercontent.com/anonymous/b2d726fd9450cc943d50/raw/a376614af92ee87308438672ed81c623894bc93c/nixos-unstable-noflash-netflix.flags (`$widevine` is expanded, but flashVersion is wrong)

This leads me to think that something about the expansion of `$widevine` broke when you fixed it, since my hacked version on top of your initial implementation works for WideVine...
