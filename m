From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: wrap manually
Date: Mon, 12 Aug 2019 03:17:41 +0000
Message-ID: <66483.c520288908@nixpkgs.nixlore.dev>
In-Reply-To: <66483@nixpkgs.nixlore.dev>
References: <66483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66483#issuecomment-520288908
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The executable name is because `wrapProgram` renames the original program from `foo` to `.foo-wrapped`. I wonder if it's worth changing `wrapProgram` to instead change it to something like `.wrapped/foo`, so the basename doesn't change. Conflicts would still have to be handled, right now they append extra `_`s to the name, so we could still end up with `.wrapped/foo_`, though I suppose `.wrapped_/foo` is also a possibility (though it might be weird to see).
