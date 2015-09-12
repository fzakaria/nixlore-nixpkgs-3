From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package build fails: too many directories
Date: Sat, 12 Sep 2015 00:32:30 +0000
Message-ID: <9707.c139692389@nixpkgs.nixlore.dev>
In-Reply-To: <9707@nixpkgs.nixlore.dev>
References: <9707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9707#issuecomment-139692389
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, same problem building findutils-4.4.2 from the tarball with Xcode tools. Many of the GNU utilities have an M4 macro that checks for getcwd problems during the configure process, and that's breaking. Anyway, this appears to be an upstream/vendor issue and not related to Nix.
