From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pluma: init at 1.18.2
Date: Mon, 07 Aug 2017 04:24:47 +0000
Message-ID: <27984.c320565732@nixpkgs.nixlore.dev>
In-Reply-To: <27984@nixpkgs.nixlore.dev>
References: <27984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27984#issuecomment-320565732
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm noticing that almost all packages in pkgs/desktops/mate are using the same source, `"http://pub.mate-desktop.org/releases/${major-ver}/${name}.tar.xz"`, but there are currently 4 different (major, minor) versions being used (atril-1.19.0, caja-1.18.0, mate-common-1.18.0, mate-desktop-1.18.0, mate-icon-theme-faenza-1.18.0, mate-icon-theme-1.18.1, mate-terminal-1.18.0, pluma-1.18.2).

I think it would make sense to refactor it so that a single version is used for all the packages distributed by this Mate source to minimize the dependencies.
