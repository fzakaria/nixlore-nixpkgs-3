From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update python-cryptography to 1.0.
Date: Sun, 16 Aug 2015 20:51:25 +0000
Message-ID: <9274.c131620674@nixpkgs.nixlore.dev>
In-Reply-To: <9274@nixpkgs.nixlore.dev>
References: <9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9274#issuecomment-131620674
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is, I believe, as far as I can take this change.

Starting from the initial changes (adding `idna`, upgrading `pyasn1`, `cryptography-vectors` and `cryptography`, now split out into individual commits), I ran `nox-rebuild` to make sure that this covered everything it could.

This lead me to add three more commits.  One upgrades the `propagatedBuildInputs` attribute for `pyopenssl` to include `pyasn1` and `idna`, both of which seem to be necessary for packages which use `cryptography`, which it already propagates.  I did this because otherwise I was adding them to several packages individually.

Then two of the packages that depend on `cryptography`, `python-SleekXMPP` and `python-Electrum` were unbuildable because the source was no longer located in the given location.  So I updated the URLs (and, inevitably, the SHAs) to reflect that.

This does not leave an entirely clean build from `nox-rebuild`!  However, I believe that the remaining failures to build (`taskw` which has a testing error, which causes `bugwarrior` to fail as well, `backintime` which has an unrelated build error, `fedpkg`, which seems to be part of the `python-fedora` stuff that already has PRs in play, and `nova` whose current version is no longer available, is three years old, and cannot be easily upgraded) do not represent issues with `cryptography`, and they're involved enough that I don't have time---and not being much of a python guy, a whole lot of enthusiasm---to try and resolve them.
