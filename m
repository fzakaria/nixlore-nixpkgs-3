From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Mon, 26 Aug 2019 14:41:03 +0000
Message-ID: <67392.c524887708@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-524887708
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I think the name could be more descriptive like `lib.getDefaultExecutable` or maybe just `lib.getExecutable`

- This function is going to fail a lot of times due to the missing file, it's seems like a slippery slope. It would be better to build another derivation that asserts the path really exists and is executable. A bit more development work with less overhead is to extend stdenv to assert drv.defaultExecutable exists at build time, so then only those packages that define that attribute can use the shortcut.
