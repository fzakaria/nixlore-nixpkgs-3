From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate lesstif: port motif to darwin and switch texlive to motif
Date: Sat, 30 Jul 2016 12:16:18 +0000
Message-ID: <17359.c236362190@nixpkgs.nixlore.dev>
In-Reply-To: <17359@nixpkgs.nixlore.dev>
References: <17359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17359#issuecomment-236362190
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp nice :) I'll comment on the changes but for the most part you just need to condition the changes for darwin only using `if stdenv.isDarwin then` and so on... Once that done it's ready for a PR :)

Edit:
I've commented on changes over at https://github.com/knedlsepp/nixpkgs/commit/d148388679275f499338aa8e4dca3ec6d1159a76. Throw me a mention when you have a PR or anything. I think it's also safe to throw in the catclock changes and any other motif package correction for darwin you have into a single PR and I'll review they work on linux. It's usually not recommended to do it all at once like that, but if we're both testing all the changes on darwin and linux, then I doubt anyone would mind.

And Thanks :) Especially for catclock :D
