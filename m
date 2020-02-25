From: "kyrias" <kyrias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter: 3.11 -> 3.12
Date: Tue, 25 Feb 2020 14:55:56 +0000
Message-ID: <79959.c590907285@nixpkgs.nixlore.dev>
In-Reply-To: <79959@nixpkgs.nixlore.dev>
References: <79959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79959#issuecomment-590907285
X-GitHub-Login: kyrias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's not really any other option though.  If someone wants the variable version they need to explicitly choose which one, as otherwise the different fonts would override eachother.

F.ex. `Inter (Variable)/Inter.otf`,  `Inter (Variable, single axis)/Inter-italic.otf`, and `Inter (Variable, single axis)/Inter-roman.otf` just have `Inter` as the font fullname, meaning that you would not be able to choose between them if all of them would be in the same output.  At least `Inter V (Variable)/Inter-V.otf` has the distinct fullname `Inter V` though.

Theoretically it might be nice to just have `Inter (Variable)/Inter.otf` as it should cover everything in `Inter/`, but there are still widely used software that does not support them well.  E.g. chromium does not: https://rsms.me/inter/var-test.html.

It also seems like the multi-axis variable version doesn't work in all applications due to the metadata being wrong as well?  https://github.com/rsms/inter/issues/142

So `Inter V` could probably be included in the regular `inter` output without causing any problems, which would let people use the variable one if they wish.  But it would also make the inter output bigger for everyone who doesn't want to use it.
