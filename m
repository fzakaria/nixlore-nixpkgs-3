From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker-compose: 1.5.2 -> 1.6.2
Date: Sun, 27 Mar 2016 01:51:12 +0000
Message-ID: <14194.c201971032@nixpkgs.nixlore.dev>
In-Reply-To: <14194@nixpkgs.nixlore.dev>
References: <14194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14194#issuecomment-201971032
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar `cached-property` test was failing because of missing `freezegun`, I updated the PR so it should work now.
`docker-compose` support python 3 so I removed the `disabled = isPy3k || isPyPy;` line. (I am not sure if the `isPyPy` was ok to remove but it seems to work fine)

It is my first contribution to python packages so any review is welcome.
