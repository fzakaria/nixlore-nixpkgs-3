From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added popcorntime package
Date: Sun, 21 Jun 2015 17:09:44 +0000
Message-ID: <8423.c113932167@nixpkgs.nixlore.dev>
In-Reply-To: <8423@nixpkgs.nixlore.dev>
References: <8423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-113932167
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @offlinehacker Thank you both. I've reworked the non-binary package to generate and fetch the css/js files. This was part of the problem, I've added 2 workarounds, one for grunt and one for bower. I found that @offlinehacker already submitted an issue for the bower problem (https://github.com/bower/bower/issues/1192).

Additionally, there was a problem with playing videos. It seems the `libffmpegsumo.so` that node-webkit comes with doesn't play the videos (missing codecs?). The library (from node-webkit) is not build from source in node-webkit, so I couldn't add the required codecs. Instead I have added the library from PopcornTime's distribution package. To circumvent this we need to build node-webkit and libffmpegsumo.so from source, but this seems like a challenge for a different PR.

Lastly, if this is alright, I can squash the commits into one for a cleaner history.
