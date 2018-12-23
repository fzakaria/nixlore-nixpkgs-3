From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Sun, 23 Dec 2018 22:43:11 +0000
Message-ID: <52580.c449667712@nixpkgs.nixlore.dev>
In-Reply-To: <52580@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#issuecomment-449667712
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elohmeier I'm seeing that they're some deps that are already in `propagatedBuildInputs` that are needed for testing that aren't in `checkInputs` in `connexion`.

I'm not sure if that was on purpose, but they should be declared as `checkInputs` if we need them for tests. 

Also I think we're missing [`decorator`](https://github.com/zalando/connexion/blob/a0ac0fd13f6857bba2563fbdda55404cfa69dde3/setup.py#L44).

> https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243776341
> I've modified that part as you suggested. However there are a lot of unit tests failing if I'm trying to build it for Python 2.7 or Python 3.6. Should we disable the tests for that versions?

Can you paste the logs somewhere after this round of review?
Perhaps we're missing something.
