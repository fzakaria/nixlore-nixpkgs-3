From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Sat, 07 May 2022 17:12:49 +0000
Message-ID: <87909.c1120243244@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1120243244
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. I am less worried as `unset CC` ended being the only problem, but it is always good to improve our infrastructure and get rid of such footguns.P

Do you feel up to the task modifying the wrappers so instead of *either* wrapping the prefixed and unprefixed binaries, they *always* wrap the prefixed and *maybe* wrap the unprefixed binaries?

`targetPrefix` can keep its existing meaning, the wrapped prefixed ones will just be there if anything ignores both it and the env vars :).
