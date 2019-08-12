From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll build can't find jekyll-gist
Date: Mon, 12 Aug 2019 12:43:11 +0000
Message-ID: <22238.c520409310@nixpkgs.nixlore.dev>
In-Reply-To: <22238@nixpkgs.nixlore.dev>
References: <22238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22238#issuecomment-520409310
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have a look at this issue specifically but I think this is caused by the same problem as #58126 (the relevant part is in "Fixing the second problem" of https://github.com/NixOS/nixpkgs/issues/58126#issuecomment-475862039).

There should be two possible solutions as roughly described in https://github.com/NixOS/nixpkgs/issues/58126#issuecomment-482269622:
- Patch the Nixpkgs wrapper to avoid setting `BUNDLE_GEMFILE` (might cause other problems and requires changes to multiple files - not trivial and untested, might not even work as expected)
- Patch Jekyll (might be the better solution but I don't know how to apply custom patches to Ruby packages in Nixpkgs, maybe there is no (easy) way to do this - and this solution is also untested).

So to sum it up: AFAIK we have identified the problem and there should be at least two possible solutions but I'm not aware of any easy way to test and apply these fixes (if someone has time to play around with the Ruby infrastructure in Nixpkgs that would be welcome :smile:).
