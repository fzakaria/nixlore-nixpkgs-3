From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sat, 28 Dec 2013 23:05:27 +0000
Message-ID: <1407.c31306905@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31306905
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek: First, sorry about my firewall + iptables mistake. Just forget what I said about that :-)

I'm not sure if there is anything missing except for the whitespace nitpick. I'm thinking about it, and letting others have a look/say.

I personally don't like the style where shell code is in column 0 and don't see how that helps preventing whitespace issues. Ignoring the indent in this case saves 6 chars. So instead having 80 char lines for shell code you get 74... it's not that big of a reduction, is it? (And I think the 80 char rule is a bit flexible, more like a guideline. If you have a >80 char line that becomes less readable when split in two, I think it's ok to leave it.)

But putting whitespace issues aside, I'm just thinking about whether we should fix kippo by giving it a command line option for the config file, or just accept it as is and merge this pull.
