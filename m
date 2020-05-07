From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `beforePlugins` removed from vim-utils causes issues for some vim plugins
Date: Thu, 07 May 2020 18:19:27 +0000
Message-ID: <86849.c625418730@nixpkgs.nixlore.dev>
In-Reply-To: <86849@nixpkgs.nixlore.dev>
References: <86849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86849#issuecomment-625418730
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then unfortunately this will not make it to your machine. `master` is published as the `unstable` channel. The releases are forked off master at some point, and after that only fixes are merged into the releases. The rule of thumb is "whatever is merged there should not disrupt anybody's workflow".

I do think that this change could be a candidate for the release branch, since in some way it fixes a regression in comparison to 19.03. @worldofpeace do you agree?

This only adds an additional option to the vim configuration that was already present in 19.03. I don't see any way in which this could break anybody's setup.

(@isaacwhanson a third option is to fix the virtualbox drivers yourself ;) `git-bisect` would probably make this relatively simple)
