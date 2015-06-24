From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The setup-hook of Qt5 add unwanted dependencies to packages.
Date: Wed, 24 Jun 2015 12:27:43 +0000
Message-ID: <8483.c114849771@nixpkgs.nixlore.dev>
In-Reply-To: <8483@nixpkgs.nixlore.dev>
References: <8483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8483#issuecomment-114849771
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I indicated on your pull request, we should not remove those lines. That the dependencies are unwanted does not mean they are unneeded. In particular:
- Removing `propagatedBuildInputs` will break every library that depends on Qt because qmake always wants all transitive dependencies to be available.
- Removing `propagatedUserEnvPkgs` will break packages at runtime if they use Qt plugins or anything they transitively depend on uses Qt plugins.

I think this is too burdensome to put on package maintainers. Instead, I will add a flag `qt5DontPropagate` which you can set to turn off `propagatedBuildInputs` and `propagatedUserEnvPkgs` on a per-package basis.
