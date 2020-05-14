From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: customize accepts alternate {g}vimExecutable value
Date: Thu, 14 May 2020 00:46:24 +0000
Message-ID: <87639.c628320480@nixpkgs.nixlore.dev>
In-Reply-To: <87639@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639#issuecomment-628320480
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It already does this, and this works no problem. Its just more idiomatic to use `mvim` with it. I think I mentioned this a few comments up. So, if the stance is we don't want to support `mvim`, that's fine its just a somewhat weird experience and have to rewire a decade or so of muscle memory. smile

Oh, right, the mvim isn't being modified by home-manager, so it's just a vanilla experience. 

"In computer science, there's three values which make sense: 0, 1, many"
Maybe it would be best to just have an array with `executablesToWrap ? [ "vim" "gvim" ]`. This would also future proof against other editors which make have different name, but support vim plugins/configuration.
