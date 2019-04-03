From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Wed, 03 Apr 2019 03:18:04 +0000
Message-ID: <58634.c479317745@nixpkgs.nixlore.dev>
In-Reply-To: <58634@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#issuecomment-479317745
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I remember you discussing your `setupHook` and I was wondering if you had someone review it other than me?

Nobody else commented on it. Our prior conversation about it is here: https://github.com/NixOS/nixpkgs/pull/52403#pullrequestreview-186149668

Basically it defines two bash helper functions to ease finding and fixing file paths hard coded in the source code, and that does not adhere to the Nix store idea (i.e. `/usr/bin/deepin-terminal`). This seems to be one of the most boring activities in packaging deepin.

Maybe in the future they can become useful enough for packaging more software, and they could migrate to somewhere more general than the `deepin` meta package. And it would be nice if they could be accessible without having to add a dependency in `nativeBuildInputs`.
