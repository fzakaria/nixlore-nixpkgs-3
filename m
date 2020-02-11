From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to install lumo because of `repo1.maven.org: Name or service not known`
Date: Tue, 11 Feb 2020 01:55:59 +0000
Message-ID: <79781.c584447035@nixpkgs.nixlore.dev>
In-Reply-To: <79781@nixpkgs.nixlore.dev>
References: <79781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79781#issuecomment-584447035
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking into this earlier tonight, I was already notified about this from @Mic92 

I discussed with core clojure developers (including Alex Miller) and it seems that there was a regression introduced where a network call is made without any clear reason. I will find a solution tomorrow night via https://github.com/NixOS/nixpkgs/pull/59414 it's always possible to start and run clojure trough java directly, or preferably use older version of clojure command line tool/exec while I make sure this regression gets looked at. I hope this isn't blocking too many people.
