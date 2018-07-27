From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix commands randomly giving "error: opening file '[': No such file or directory"
Date: Fri, 27 Jul 2018 22:50:01 +0000
Message-ID: <43796.c408557679@nixpkgs.nixlore.dev>
In-Reply-To: <43796@nixpkgs.nixlore.dev>
References: <43796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43796#issuecomment-408557679
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing that this also occurs with `nix-env`, I think it's a Nix rather than NixOS issue. Something to do with buildenv, or even the `/bin/sh` impurities. I don't know much but hear Nix comes with some busybox things relating to `/bin/sh`. Maybe they did something POSIX-violating like remove the `[` executable because it was a shell builtin.
