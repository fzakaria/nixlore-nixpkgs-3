From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Pleasant Ruby support
Date: Mon, 18 Aug 2014 21:22:14 +0000
Message-ID: <3491.c52557185@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491#issuecomment-52557185
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan `buildPhase` unpacks and rebuilds the gem from the spec. This was originally so that I could run tests inside the source tree, but that didn't really pan out since there's no standard test one-liner for ruby (`rake spec` is the closest, but still barely supported). Other than that, it would make it possible to include patches. If for some reason building from the spec fails, which it occasionally does, `dontBuild` will force it to install from the downloaded .gem file.
