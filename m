From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Wed, 06 May 2020 22:45:02 +0000
Message-ID: <84232.c624929509@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-624929509
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be most gracious of you, but nevermind, I've somehow successfully built qutebrowser and webengine without realising... As you can tell from my comment, nix frequently conspires against my expectations. Which in the end means this seems to build for me all right!

Besides a few other apps you don't mention to be broken not being broken, I checked on some others that might affect me:

 - nheko is supposedly fixed in https://github.com/NixOS/nixpkgs/pull/85922 (merged). Not been able to verify yet, since I'm apparently terrible at github-git translation.
- quaternion gets an update in https://github.com/NixOS/nixpkgs/pull/84160 (merged) which lets it both build and run.
 - digikam fails way before any real problem, an apparent checksum mismatch on https://github.com/NixOS/nixpkgs/pull/84232/commits/97ce35ea1637210081c9353a81e51b92eb922ca2#diff-c7c1cea8cd1fc212a3af4b8c39e28e87R47. Apparently we're six months behind, which may be due to KDE not syncing their [upstream repo](https://invent.kde.org/kde/digikam) to the [github mirror](https://github.com/kde/digikam) we download from. Unsure on how to proceed in this case (Update from upstream directly? Find whoever's responsible for KDE's mirrors on github so they can check what's up and wait until that's cleared up?).

I'll report with more details about digikam once I finish shaving the required yaks, which don't appear to be few...
