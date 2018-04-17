From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: fix directory permissions
Date: Tue, 17 Apr 2018 22:22:38 +0000
Message-ID: <39043.c382174710@nixpkgs.nixlore.dev>
In-Reply-To: <39043@nixpkgs.nixlore.dev>
References: <39043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39043#issuecomment-382174710
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found what made this necessary on my side... I used a custom phpfpm pool and nginx vhost, which resulted in a different user trying to write to the directory. When I switched to the `virtualHost` option and left out the pool option, this change became obsolete.

I think this could be more or less a problem around webservices: should we include webserver configuration with the service or not? If yes, should it have TLs or not etc. etc...
