From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Wed, 20 Nov 2019 17:07:27 +0000
Message-ID: <71166.r320130666@nixpkgs.nixlore.dev>
In-Reply-To: <71166@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#pullrequestreview-320130666
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I can think of absolutely *no* good reason why a package would want to import from `pipenv`. 

I had a quick look at the `setup.py` and what is done there is just ridiculous. They use `pipenv ` to create an env, an then use `pipenv` to convert the locked dependencies for `setuptools`.  I get why they do that as it simplifies some of their work but its not what should be done in a `setup.py`. That whole part needs to be patched out before it can go in Nixpkgs.

Pipenv should not be module but remain an application.
