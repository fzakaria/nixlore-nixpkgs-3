From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Thu, 27 Aug 2015 09:55:08 +0000
Message-ID: <9471.c135368456@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-135368456
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's hard for me to judge whether the test suite failure is harmless. It looks like we updated some Perl bindings to ImageMagick, and that update changed the API somehow, breaking the test. IMHO, it's conceivable that the update would break production, too. Personally, I don't care much because I don't use the ImageMagick module for anything, but others might. Anyway, I'm not sure what we can do other than downgrading that plugin.  I'll try a git-bisect to find out what caused the test suite failure in the first place.
