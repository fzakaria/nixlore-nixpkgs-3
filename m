From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 1.5.2 -> 1.6.2
Date: Tue, 29 May 2018 16:12:46 +0000
Message-ID: <41208.c392836361@nixpkgs.nixlore.dev>
In-Reply-To: <41208@nixpkgs.nixlore.dev>
References: <41208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41208#issuecomment-392836361
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `1.6.0`, Træfik normally ships a webui (https://github.com/containous/traefik/pull/2226) at http://localhost:8080/dashboard/, displaying current configuration, status and latest errors (if enabled).

The upstream build process seems to include spinning up a docker container, basically compiling files in `webui` using `ng build --prod --no-delete-output-path --output-path ../static/` (from inside `webui` folder), which is then baked into the binary using `go-bindata`.

Our build process leaves the `static` folder empty, so the dashboard would return a 404.
We should at least document that, but it would be even better if we shipped the dashboard too, as it's really nice :-)

I tried packaging ng and the `webui` subproject using [`yarn2nix`](https://github.com/Profpatsch/yarn2nix/), while trying to bump this package at an earlier attempt, but wasn't that successful.
I got all dependencies properly nixified, but had problems with building the `ng` binary itself.

Maybe you can take a look, too?
