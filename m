From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Tue, 28 Jul 2020 23:10:23 +0000
Message-ID: <84232.c665340039@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-665340039
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested some more applications and only had to change one more application (sdrangel) to Qt 5.12.

The deepin packages (specifically deepin.dde-api) don't build on master, so I couldn't check if this breaks anything. If there are no active maintainers I think we should probably put a eval warning in place to inform users that their package needs some help.
(CC @romildo)

netease-cloud-music builds when it and the deepin packages, and thus qcef, are changed to be built with Qt 5.12. However both on master and with this fix, it crashes on startup, so I did not make an effort to commit this change.
(CC @Ninlives)

I think this is finally getting ready to be merged. I think we should first get this through and then tackle Qt 5.15 in a seperate PR.
