From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octoprint fails on 19.09 due to aiohttp-3.5.4 being incompatible with python2.7
Date: Sun, 27 Oct 2019 15:14:19 +0000
Message-ID: <71940.c546703733@nixpkgs.nixlore.dev>
In-Reply-To: <71940@nixpkgs.nixlore.dev>
References: <71940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71940#issuecomment-546703733
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my research, it seems like Octoprint 1.3.11 began using `sentry-sdk` for version tracking, in result depending on `aiohttp` few layers deeper - and it does not support python27.

`sentry-sdk` had `calary` dependency that seemed unnecessary (at least from `pip` dependencies). Seems like removed it solved my issue.

See pull requset: https://github.com/NixOS/nixpkgs/pull/72099
