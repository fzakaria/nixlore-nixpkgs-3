From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper incurs 10 second overhead per link for large projects
Date: Wed, 26 Jul 2017 12:22:28 +0000
Message-ID: <27609.c318037082@nixpkgs.nixlore.dev>
In-Reply-To: <27609@nixpkgs.nixlore.dev>
References: <27609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27609#issuecomment-318037082
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it was not taking 3 minutes like you say. It was taking 2 seconds for largest known input

@orivej For your use case maybe, but for my project, it took 3 minutes, because I have a couple more entries in my `.rsp` file. If the algorithm is quadratic, the time explodes quickly.

> And here also there is no need to change the language if what is needed is to change the algorithm.

That is true, those are independent concerns; I wanted to solve them both in one go because (apparently) bash makes it very hard to get things right.
