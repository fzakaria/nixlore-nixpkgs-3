From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for PEP 513 "manylinux1" wheels
Date: Fri, 25 Oct 2019 15:46:07 +0000
Message-ID: <71935.c546406943@nixpkgs.nixlore.dev>
In-Reply-To: <71935@nixpkgs.nixlore.dev>
References: <71935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71935#issuecomment-546406943
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there are two situations here:

1. Building `manylinux1` wheels
2. Using `manylinux1` wheels

The first is interesting for the wider Python community as we could provide reproducibly built wheels. The second...we already support universal wheels so I suppose this is a logical continuation.

In that case, I propose for 2) a separate function that takes a wheel, the manylinux1 deps from #55812 and potentially extra deps, and produces a new wheel. That wheel could then be consumed by `buildPython*` and the hooks we have.
