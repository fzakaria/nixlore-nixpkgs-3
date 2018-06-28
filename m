From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Check syntax also at build time
Date: Thu, 28 Jun 2018 11:47:31 +0000
Message-ID: <35395.c401007864@nixpkgs.nixlore.dev>
In-Reply-To: <35395@nixpkgs.nixlore.dev>
References: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395#issuecomment-401007864
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> may this help ?
> https://github.com/yandex/gixy

Hmm, this catches the most extreme syntax errors (like forgetting `}`), but doesn't seem to catch more basic syntax errors (forgetting `;`) and also doesn't seem to have any idea over what directives nginx supports (e.g. you can change `listen` to `listena` and it's happy with that.

It feels like we need to urge upstream to get a "pure" syntax checking feature in to do this well.
