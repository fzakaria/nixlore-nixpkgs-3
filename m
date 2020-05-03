From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: fix --with-upstream-urllib3
Date: Sun, 03 May 2020 21:33:19 +0000
Message-ID: <86668.c623185813@nixpkgs.nixlore.dev>
In-Reply-To: <86668@nixpkgs.nixlore.dev>
References: <86668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86668#issuecomment-623185813
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is some interplay between what is in the "python_telegram_bot.egg-info" of the PyPi package and `include_package_data=True,` option, which makes it install things that are not listed in MANIFEST.in. Not sure how to fix this.
