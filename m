From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Thu, 31 Dec 2026 15:20:27 +0000
Message-ID: <609195.c8257926435@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8257926435
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231152027.qYm9DrUe66ZytNUUXsnI7_lmCuJnn-2AfNJwibEealg@z>

I believe that all the reasons for and against this have been stated and the lack of formal definitions makes the decision subjective.

I personally lean on the side that channel blockers should aim to avoid breakage for their respective user groups. While I recognize that there are many users of cachix or devenv, I wouldn't consider them a core or essential part of NixOS.

I don't think other popular tools like `nh` or `npins` should be channel blockers either.

---

Apart from implementing notifications for failed builds in Hydra, I think you might also be able to host your own CI, that rebuilds your packages against master regularly. Perhaps you could even use this to host your own channels and cache?

Not only would this ensure that cachix and devenv are always available to the users of this channel, It would also catch breakage of these packages sooner than whenever new Hydra evals are created.

The main downside I see is that users would need to spend more effort setting this up locally.
