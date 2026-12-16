From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/dotnet: get rid of all uses of `rec`
Date: Wed, 16 Dec 2026 19:13:55 +0000
Message-ID: <602808.c7782621899@nixpkgs.nixlore.dev>
In-Reply-To: <602808@nixpkgs.nixlore.dev>
References: <602808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602808#issuecomment-7782621899
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this part of some global effort to phase out `rec`?

not one I'm aware of, just something that stands out to me that I'm fixing up

> I see some recent examples of removing `rec`, but none that resort to using `lib.fix`.

usually it's replaced in a `stdenv.mkDerivation` which allows you to just switch the attrs into a function that takes the final attrs and returns attrs, `lib.fix` works in a similar way but 1. works on any attrset 2. replaces with `self` fields only once

I'm only starting to learn about functions from `lib.fixedPoints` but I think this is good enough and definitely nicer than a let in and fully gets rid of `rec`'s scoping issues
