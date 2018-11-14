From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Renames stateVersion to stateEpoch
Date: Wed, 14 Nov 2018 12:26:09 +0000
Message-ID: <50112.c438644764@nixpkgs.nixlore.dev>
In-Reply-To: <50112@nixpkgs.nixlore.dev>
References: <50112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50112#issuecomment-438644764
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally approve `stateEpoch`, would it only be for `nixos-unstable` users to be able to use it without necessarily being forced to opt-in future changes.

I also don't really see what extra layer of indirection there is: it's just comparing a version vs. comparing a digit, it just decouples orthogonal concerns (releases vs. backwards-compat-breakage).

Finally, I think `stateEpoch` shouldn't have a default value, and should eval-fail if not present: a friend already deleted `stateVersion` not knowing what it was doing, and the next postgresql update… well, you get the idea.
