From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawpile: add build options and split into multiple top-level attrs
Date: Sat, 23 Mar 2019 10:44:39 +0000
Message-ID: <57573.c475859339@nixpkgs.nixlore.dev>
In-Reply-To: <57573@nixpkgs.nixlore.dev>
References: <57573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57573#issuecomment-475859339
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Thanks for the review!

> What problem are you solving with this

I want to separate client and server, so people can install for example just the server part without bringing in GUI/client deps, but yeah, I got carried away and added `-headless` and `-kis`.

What about:
* keeping all the options as arguments
* adding two extra args to enable/disable the optional deps
  * or even an arg for each optional dep (`enableGifSupport` etc)
* just adding a `-server-headless` variant so hydra can build it
