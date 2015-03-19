From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: propagatedUserEnvPackages vs. propagatedUserEnvPkgs
Date: Thu, 19 Mar 2015 21:59:43 +0000
Message-ID: <776.c83774434@nixpkgs.nixlore.dev>
In-Reply-To: <776@nixpkgs.nixlore.dev>
References: <776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/776#issuecomment-83774434
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also looking for some explanation of this `passthru` attribute in the kde-4 expressions. Looks like it is something specific to it and it was meant to be a generic mechanism to propagate some dependency information but it was not properly implemented (only the propagated-user-env-packages part is used). E.g. `kdelibs/kdelibs.nix` sets `passthru.wantsUdisks2` which is then never used. But I’m not sure how this works exactly. Does anyone know what was going there?

Also it looks like other derivations also have the `passthru` attribute, but I couldn’t figure out how this magic works and what it actually does.
