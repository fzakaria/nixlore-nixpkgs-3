From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest: do not store .pytest_cache in $out
Date: Sat, 01 Sep 2018 09:45:00 +0000
Message-ID: <40273.c417846959@nixpkgs.nixlore.dev>
In-Reply-To: <40273@nixpkgs.nixlore.dev>
References: <40273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40273#issuecomment-417846959
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is indeed the incorrect phase, I forgot about the order. The solution is to use `postCheckHooks` instead. However, it is important that when `checkPhase` is overridden, the `postHook` is still ran. Here we could use https://github.com/NixOS/rfcs/pull/32.
