From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Thu, 21 Nov 2019 05:03:34 +0000
Message-ID: <71166.r320641572@nixpkgs.nixlore.dev>
In-Reply-To: <71166@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#pullrequestreview-320641572
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can think of absolutely _no_ good reason why a package would want to import from `pipenv`.
> 
> I had a quick look at the `setup.py` and what is done there is just ridiculous. They use `pipenv ` to create an env, an then use `pipenv` to convert the locked dependencies for `setuptools`. I get why they do that as it simplifies some of their work but its not what should be done in a `setup.py`. That whole part needs to be patched out before it can go in Nixpkgs.
> 
> Pipenv should not be module but remain an application.

Good points. Patching the pipenv-using packages was easy, so I'll do that instead of exposing pipenv as a library.
