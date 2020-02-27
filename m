From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++ fails to build on master
Date: Thu, 27 Feb 2020 15:33:02 +0000
Message-ID: <79761.c592024691@nixpkgs.nixlore.dev>
In-Reply-To: <79761@nixpkgs.nixlore.dev>
References: <79761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79761#issuecomment-592024691
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tracked this down to the fact, that in the mentioned commit, the libc-cflags file became multi line and somehow giving the resulting multi line flag to make breaks.

There are two ways how this could be fixed, either directly here, by adding a tr after the cut`ing of the libc-cflags file or in the cc-wrapper by doing the same there. 

I would prefer to do the second one and will prepare a PR for this to staging (because is leads to nearly everything being rebuild).

cc @Ericson2314 @orivej
