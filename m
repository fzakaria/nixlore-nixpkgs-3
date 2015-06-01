From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds antimony 0.8.0b CAD program
Date: Mon, 01 Jun 2015 23:09:48 +0000
Message-ID: <8094.c107742918@nixpkgs.nixlore.dev>
In-Reply-To: <8094@nixpkgs.nixlore.dev>
References: <8094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8094#issuecomment-107742918
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just finished my own packaging of antimony, when discovering this pull request. For reference https://gist.github.com/bendlas/7325e1ad122334105ede

Mostly your package works the same as mine, the differences are:
- I refer to `python3` and `qt5` instead of your `python34` and `qt54`
  Python and QT seem to take their semver seriously, so probably no harm in following the nix default
- I build in the qt directory, that way `make install` installs the binary as well (a bug upstream)
  This obsoletes your postInstall
- Your explicit handling of the GIT\* env vars is a great touch
- Your package builds `0.7.9`, my package builds a recent development commit. Current release is `0.7.9b`

Your version builds fine and I very much want to see this in nixpkgs. I think that this PR is ready to be merged.
