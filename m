From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade digikam: 6.2.0 -> 6.4.0
Date: Wed, 12 Aug 2020 02:39:18 +0000
Message-ID: <77581.c672495036@nixpkgs.nixlore.dev>
In-Reply-To: <77581@nixpkgs.nixlore.dev>
References: <77581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77581#issuecomment-672495036
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the way digiKam located exiv2 changed between versions 6.3.0 and 6.4.0.

In prior versions of digiKam, there was a file `core/cmake/modules/FindExiv2.cmake`, but this was removed in [06e77271d72fe5e4abeb38641f3addc2cfbff126](https://invent.kde.org/graphics/digikam/-/commit/06e77271d72fe5e4abeb38641f3addc2cfbff126) with the commit message:

> Exiv2 is now released with exported targets using cmake rules. No need to have a dedicated find exiv2 cmake script. Bump minimal version to 0.27.1

...it then tries to add exiv2 as `target_link_libraries(digikamcore PRIVATE ... exiv2lib)`, which fails. See: [core/app/DigikamCoreTarget.cmake#L146](https://invent.kde.org/graphics/digikam/-/blob/v7.0.0/core/app/DigikamCoreTarget.cmake#L146)
