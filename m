From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom: broken dependencies with nixpkgs-master
Date: Thu, 14 Apr 2016 13:46:07 +0000
Message-ID: <14660.c209950233@nixpkgs.nixlore.dev>
In-Reply-To: <14660@nixpkgs.nixlore.dev>
References: <14660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14660#issuecomment-209950233
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a brief look, `buildEnv` is used

1) In various wrappers to bring together things -- that's mostly `bin` outputs, occasionally non-splitted things like plugins.
2) To link libraries like in this case -- arguably this is an improper use and it should be done with `makeLibraryPath` instead (but cannot always be done this way, I think).
3) Misc cases -- for example, I want both `lib` and `bin` outputs in `buildFHSEnv`.
4) To, well, bring programs together.

So I think the current choice is okay but I don't have any numbers.
