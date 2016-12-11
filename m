From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] planner: making Gantt and Resource Usage views usable
Date: Sun, 11 Dec 2016 06:33:32 +0000
Message-ID: <21012.c266266198@nixpkgs.nixlore.dev>
In-Reply-To: <21012@nixpkgs.nixlore.dev>
References: <21012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21012#issuecomment-266266198
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, "specific" wasn't quite right term. I meant that it seemed to happen due to some conditions which may only exist on Nix OS or something with similar features (multiple versions of packages routinely present on the same system and reachable simultaneously).

The channel was 16.03 with Gnome 3 desktop enabled in the configuration; since Planner didn't exist there yet, it was installed via `nix-env --file <current-nixpkgs> --install planner` -- yes, that's probably not very common setup.
Then I upgraded to 16.09 and installed Planner as usual, and indeed the totally black background disappeared; but I noticed there is no dashed lines anymore... So it probably works just because someone already "redirected" the dashed line-style to the solid one, right in the libraries.

Still, I have few thoughts on this whole situation

- that mix of versions shouldn't cause such a problems (the isolation is not perfect)
- the "stock" version of Planner works without the patches just because dashed lines were disabled altogether in the supporting libraries
- zero-width lines as such aren't a robust concept in CG: these aren't exactly *lines* -- they are *stripes*, but zero-width stripes may indeed be called line *segments*, although it means they must be *invisible*
- just because zero width *can* cause such a problems, even in some rare combinations of versions, it shouldn't be used, especially since one-pixel width is okay and should still behave as intended
- BTW, the fact that the documentation doesn't exclude `0` as an allowed value doesn't yet mean to me that it is "perfectly valid" -- rather that the interface isn't perfect. Here's another "incident" with dashed lines...

http://tex.stackexchange.com/questions/210125/tikz-zero-width-line-with-dashed-line#210126

Now I'm going to close the PR and thank you for your attempts to reproduce the issue.
Gnome Planner team seems to hate GitHub; I don't know, maybe I'll try to ask for their (re)view later.
