From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumSuidSandbox does not work for (non-free) Chrome
Date: Sun, 05 Feb 2017 21:39:23 +0000
Message-ID: <22422.c277551772@nixpkgs.nixlore.dev>
In-Reply-To: <22422@nixpkgs.nixlore.dev>
References: <22422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22422#issuecomment-277551772
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remembered that I'd already fixed exactly this problem for Unity3D. I don't have motivation to fix this for Chrome but one needs to do this:

1. Make `pkgs/development/tools/unity3d/unity-nosuid.c` a separate package (for reusing);
2. Add it to `LD_PRELOAD` in Chrome Bash wrapper.

Should be a good first bug; let's mark it as such.
