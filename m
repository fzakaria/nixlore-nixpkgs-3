From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteor: init at 1.2.0.1
Date: Fri, 25 Sep 2015 19:00:43 +0000
Message-ID: <10064.c143323058@nixpkgs.nixlore.dev>
In-Reply-To: <10064@nixpkgs.nixlore.dev>
References: <10064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10064#issuecomment-143323058
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This procedure seems to have a few issues:
- Downloads binaries during build, making this not a fixed derivation
- Downloads binaries when run, making the software not the same across runs even were the derivation fixed
- Uses copies of nodejs + mongodb, resulting in duplication of software without separate packages

The last one can be overlooked, but the first problem will break basic principles that make the nix store work (derviations with the same hash will produce different trees when evaluated at different times), and the second will break user reasoning about installed programs.

To fix the this problem, you could use `fetchurl` and friends to grab the components `meteor` is going to use from some fixed url+hash, then neuter out all the autoupdate features. I know this is hard, because I tried to do it and failed, but without this it's going to break repeatable builds.
