From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add missing Plover deps
Date: Fri, 18 Oct 2019 20:38:37 +0000
Message-ID: <71335.r304125733@nixpkgs.nixlore.dev>
In-Reply-To: <71335@nixpkgs.nixlore.dev>
References: <71335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71335#pullrequestreview-304125733
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@KoviRobi Is correct in that you need to use https://github.com/KoviRobi/nixpkgs/commit/a41f4a7ed7201c9897913d2d30a7a1ff0771b7ff. The issue was `wrapQtAppsHook` wasn't added, and `mkDerivationWith` will add this automatically to `nativeBuildInputs`.

Also correct in that, we should be using `buildPythonApplication` and not `buildPythonPackage`. Unless it really is being used as a python module.

Lastly, we have pinned python version's here (specifically `python36Packages`).
Is this strictly needed? Or can we use `python2Packages` `&&` `python3Packages`.
