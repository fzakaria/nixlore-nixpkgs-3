From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CLASSPATH warning in leiningen
Date: Tue, 04 Dec 2018 01:29:43 +0000
Message-ID: <51448.c443935159@nixpkgs.nixlore.dev>
In-Reply-To: <51448@nixpkgs.nixlore.dev>
References: <51448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51448#issuecomment-443935159
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I guess what you're saying that it would be expected behaviour for regular nix-shell users, while being unexpected for leiningen users.

I would say so.

> So maybe it would be best to patch out the warning in nix then?

That would be to the detriment of Nix users not in a nix-shell, which could not benefit from the warning any more.

Thinking about it again, the best course of action would be to move the leiningen jar from `share/java` to a place where it's not picked up by `set-java-classpath.sh`.
Its proper place isn't in `share/java` anyway, since it's an uberjar containing all its dependencies.

In all the remaining cases, where you actually compose your classpath via nix, but then still run leiningen, the warning is appropriate.
