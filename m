From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically generate LUA_PATH
Date: Sat, 30 Sep 2017 16:03:26 +0000
Message-ID: <29957.c333318019@nixpkgs.nixlore.dev>
In-Reply-To: <29957@nixpkgs.nixlore.dev>
References: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-333318019
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that the hook iterates over buildInputs of the lua package

I think that you need to make it so that every lua package has a `propagatedNativeBuildInputs` dependency on a package whose `setupHook` augments `envHooks` with a shell function that accepts the path to a lua package as its first argument and extends LUA_PATH/LUA_CPATH.
