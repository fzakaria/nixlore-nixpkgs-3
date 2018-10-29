From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Disallow references to nativeBuildInputs
Date: Mon, 29 Oct 2018 19:35:31 +0000
Message-ID: <49417.c434049255@nixpkgs.nixlore.dev>
In-Reply-To: <49417@nixpkgs.nixlore.dev>
References: <49417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49417#issuecomment-434049255
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The one thing is actually I think we need to do allowedReferences on the other deps, rather than disallowedReferences on those deps, because of the case where something is a both a build-time and run-time dep in the native build.

I think this addresses that. We do "build time deps" - "runtime deps" with lib.subtractLists. The dev output thing could be an issue still.
