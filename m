From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Wed, 15 Aug 2018 12:59:44 +0000
Message-ID: <44341.c413189834@nixpkgs.nixlore.dev>
In-Reply-To: <44341@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#issuecomment-413189834
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Riemann has a built in mechanism to allow this in that it will add all Clojure files in the directory of the config file onto the classpath.

Okay that's an argument, there's no other way to achieve this? No direct argument to pass for adding stuff to the classpath? Doing it via this configDir/configFile way seems a bit ugly.

Also, if we keep this, you can just use a single option for `configFile` instead of `configDirectory` and `configFileName`, since the only place you use these new options is to pass a single file to it (`"${cfg.configDirectory}/${cfg.configFileName}"`). Clojure would then automatically use `dirname configFile` as the directory.
