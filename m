From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Sat, 21 Sep 2013 22:04:18 +0000
Message-ID: <1000.c24871584@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-24871584
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try to log out and back in again? Aspell can unfortunately only handle one dict-dir directive, and the decision on which dict-dir to use is made in when you log in (in /etc/profile). So it is actually the expected behaviour that aspell doesn't find its dictionary until you log in again.

The only real fix is to patch aspell, teaching it to look at a list of dict-dirs. Other distros don't have this issue, because they just have a single place for aspell to look for dictionaries. But in nix they can be located in different profiles.
