From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Mon, 09 Mar 2020 17:56:31 +0000
Message-ID: <82158.c596684514@nixpkgs.nixlore.dev>
In-Reply-To: <82158@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#issuecomment-596684514
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, take in count that i'm working a lot on the appimage integration on nixpkgs, and i can give some hints why it's cleaner when we have such things in our repo : 
* pkgs/development/tools/unityhub/default.nix => no version because was not forced (so current sha is broken @tesq0  ).
* pkgs/applications/editors/standardnotes/default.nix => pollute HOME since it use appimage-run (i fix it in #81812 .
* #75392 my own soulseekqt package, month to merge
* #80402 that would work as it is, still in PR, lot of job for a closed chat software.
* #38037 people won't contribute, step to high...

i know there still improvement to be done, specially automatise desktop integration in installPhase or extraInstallCommands, but the best is ennemy of the good.
