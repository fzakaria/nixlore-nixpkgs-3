From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update versions
Date: Fri, 22 May 2015 18:43:22 +0000
Message-ID: <7402.c104740921@nixpkgs.nixlore.dev>
In-Reply-To: <7402@nixpkgs.nixlore.dev>
References: <7402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7402#issuecomment-104740921
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across most of this because I have been playing around with the chromium build trying to clean up some of the unnecessary abstraction and get widevine working.

I have mostly tracked down a solution to https://crbug.com/462153.  `gyp_chromium` isn't passing
`--depth` to `gyp` so it is never set.  `--depth` is a chromium specific workaround that is a poorly done hack.  If it isn't set if looks for a directory titled 'src' to find the source files within, which would be a nightmare to satisfy.  One option is we could add a patch `gyp` so that the depth argument also excepts an environment variable so that we wouldn't have to deal with hacking `gyp_chromium`. This would require the least modification if it works and could be done with `sed`.
https://chromium.googlesource.com/external/gyp.git/+/master/pylib/gyp/__init__.py#300
https://chromium.googlesource.com/external/gyp.git/+/master/pylib/gyp/__init__.py#424

Out of curiosity what do you mean by gyp2nix? If it is what I think it is I am not sure that it would be a clean solution.
