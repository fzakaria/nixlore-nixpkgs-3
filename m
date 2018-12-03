From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CLASSPATH warning in leiningen
Date: Mon, 03 Dec 2018 20:01:13 +0000
Message-ID: <51448.c443849849@nixpkgs.nixlore.dev>
In-Reply-To: <51448@nixpkgs.nixlore.dev>
References: <51448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51448#issuecomment-443849849
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > rather than finding lein that way, I suggest you patch the lein location in the bin/lein script instead

that's actually what we do https://github.com/NixOS/nixpkgs/blob/e42d10957d87a5837085cd3273f97e50b67e987d/pkgs/development/tools/build-managers/leiningen/default.nix#L39

`CLASSPATH` is set as a side effect of the java setup hook https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/set-java-classpath.sh

There is an argument to be had on whether it's more correct to unset CLASSPATH in the wrapper script or leave it.

Depending on how leiningen constructs its classloaders, leaving in the CLASSPATH should make leiningen use Nix' dependencies instead of its own, which, in a nix-shell, is arguably the desired behavior. Also the 'infectious' behavior is part of the expectation in a nix-shell.
