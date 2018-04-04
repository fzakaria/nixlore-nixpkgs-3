From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove wlroots and rootston
Date: Wed, 04 Apr 2018 01:08:43 +0000
Message-ID: <38344.c378447354@nixpkgs.nixlore.dev>
In-Reply-To: <38344@nixpkgs.nixlore.dev>
References: <38344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38344#issuecomment-378447354
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @emersion, I just noticed this issue. We are aware that there is no official release yet, for that reason it is currently named "wlroots-unstable-2018-03-16" (adding "unstable" is a general nixpkgs naming convention for unreleased packages). This name should hopefully imply that this isn't stable yet. The main reason I packaged it was to track it's progress and make sure we don't run into a lot of NixOS specific problems (e.g. https://github.com/swaywm/wlroots/commit/e457967e3f79c0d513628d7732e871c24ba6fd64, even though this should affect other platforms as well), when `sway` switches to `wlroots` (i.e. that we don't need to spend a lot of time packaging sway 1.0). I also used it to run some tests if there are any runtime problems. And at the time I packaged it, I thought it would be stable by the end of 2017 ("My goal is to ship sway 1.0 before the end of the year." - https://sircmpwn.github.io/2017/10/09/Future-of-sway.html), but as we know now, this didn't happen (I don't really know what the current timeline looks like but AFAIK it might take some time).

Also we don't provide regular updates (the last one was from 2017-12-22 to 2018-03-16) because it isn't intended to be used for development purposes or as dependency of other packages. So if it's ok for you I'd suggest that you simply ignore this package and break the API as you wish ;) - We won't complain :D

**Edit**: And btw if you don't want other people to package `wlroots` yet you could e.g. put a bold comment at the top of the readme, that the API is unstable, might be broken, and `wlroots` shouldn't be packaged yet. I don't know if that would really help but at least everyone visiting https://github.com/swaywm/wlroots would be aware of it (just to give you the perspective from an outsider, e.g. I wasn't aware of this) ;)
