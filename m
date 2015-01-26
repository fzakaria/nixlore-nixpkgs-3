From: "malyn" <malyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcm: Use Nix store path for RCM_LIB
Date: Mon, 26 Jan 2015 19:09:38 +0000
Message-ID: <5959.c71518078@nixpkgs.nixlore.dev>
In-Reply-To: <5959@nixpkgs.nixlore.dev>
References: <5959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5959#issuecomment-71518078
X-GitHub-Login: malyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see, so if use `${name}` in the src/url then I need to specify `rec` in order to get at that name?  That helps a lot with my understanding of `rec`.

I tried a couple of other options before I went with the patch, including `sed` in patchPhase, but Nix didn't like the characters that I was using (`.`, `$`, etc.) in the regular expression.  I would be happy to go back and try out the `sed`-based method if you have any tips for dealing with that.  A quick search through the nixpkgs tree during my attempts at making `sed` work only produced basic replace-style uses of `sed` and not more complex things with special regex characters.
