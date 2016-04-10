From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify usage of -git suffix
Date: Sun, 10 Apr 2016 17:48:56 +0000
Message-ID: <14572.c208029847@nixpkgs.nixlore.dev>
In-Reply-To: <14572@nixpkgs.nixlore.dev>
References: <14572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14572#issuecomment-208029847
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that makes this potentially useful is `nix-env` picking the latest available version by default. However, picking derivations by their names gives us enough problems and possibly [would be a thing of the past](https://gist.github.com/edolstra/efcadfd240c2d8906348). If we want to account for this case however, maybe we want to have this suffix only when both "snapshot" packages and regular ones are available, _and_ regular version is preferred (which is mostly the case)? Then it would prevent `nix-env` from picking nightly version.

Also, of course when we have both versions we want to name their _attributes_ differently (`hello` vs `hello-git`).
