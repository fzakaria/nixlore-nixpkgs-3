From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport to 16.03: spotify: 1.0.26.125.g64dc8bc6-14 -> 1.0.27.71.g0a26e3b2-9
Date: Thu, 14 Apr 2016 13:37:37 +0000
Message-ID: <14689.c209945365@nixpkgs.nixlore.dev>
In-Reply-To: <14689@nixpkgs.nixlore.dev>
References: <14689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14689#issuecomment-209945365
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Sure. If I understand it, one of the spotify releases depended on a version of libcurl that links to openssl 1.1.0. However, spotify itself was linking via openssl 1.0.0/1.0.1. That was either due to our build OR a bug within the spotify deb itself. 

The spotify package got upgraded quickly on their Debian repo so it is hard to tell from my end. There isn't much info on the spotify community forums either.

Upgrading spotify then required using the standard openssl package instead of openssl 1.0.1. 

I added the fix for 15.09 and master, not sure whether it would get in 16.03 automatically (it didn't).
