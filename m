From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] lxqt: 0.13.0 -> 0.14.0
Date: Sat, 09 Feb 2019 01:01:15 +0000
Message-ID: <55365.r201840189@nixpkgs.nixlore.dev>
In-Reply-To: <55365@nixpkgs.nixlore.dev>
References: <55365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55365#pullrequestreview-201840189
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw in a few expressions that `patchPhase` was used directly and should be using `postPatch`.
This can be a problem as it will prevent you from adding any patches.

Noticed also because of how they have their CMakeLists.txt set up, you have to add
```
substituteInPlace CMakeLists.txt \
      --replace "\''${LXQT_TRANSLATIONS_DIR}" "''${out}/share/lxqt/translations"
```
to pretty much everything.

This is not a blocker to merge but it would be a nice improvement if we didn't have to do that.
Possibly open an issue upstream with possible solutions.

Additionally, I've noticed translations we're broken in Plasma. are they working here?
(possibly non-related issue)
