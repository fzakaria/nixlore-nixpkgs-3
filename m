From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Sun, 20 Mar 2016 10:59:56 +0000
Message-ID: <13939.c198897106@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-198897106
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what Python also used to do until recent refactoring. 

We (the Python maintainers, mainly being me and @FRidh) decided not to maintain and support this feature, because there're lots of things to fix already and imperative package management is very limited.

Nevertheless, you should be possible to write a simple stdenv adapter to suit such needs. I'm +1 linking the github repository that supports this feature and willing to direct issues/questions there.

Note: you can still use `python.buildEnv` and using relative paths to `$PREFIX` should achieve the same effect as Nix profiles.
