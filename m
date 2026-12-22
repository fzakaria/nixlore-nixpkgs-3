From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/fail2ban: various fixes
Date: Tue, 22 Dec 2026 23:03:37 +0000
Message-ID: <605958.c7971112567@nixpkgs.nixlore.dev>
In-Reply-To: <605958@nixpkgs.nixlore.dev>
References: <605958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605958#issuecomment-7971112567
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222230337.NJCA5BVg-OxL4pjI4aZZ48uxvVvT6eDfwPYCYoXMiDw@z>

Thanks, I think you are the first person to actually use the `filter` option, since everybody else seems to just use `settings` for that (~~I have no other explanation for why nobody else has complained yet about the bug you fixed~~ I just found a pull request containing a fix for exactly this issue, I just wasn't notified and missed it).

Is there a particular reason why the list to multi-line string logic was only enabled for the filters?
It seems the logic which handles the parsing of idented lines is part of the [`configparser`](https://docs.python.org/3/library/configparser.html#supported-ini-file-structure) module from the Python standard library, which would allow the same logic to be applied for the main configuration file.
