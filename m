From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Fri, 11 Aug 2017 11:21:01 +0000
Message-ID: <28057.c321787200@nixpkgs.nixlore.dev>
In-Reply-To: <28057@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#issuecomment-321787200
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @dezgeg. It might be nice to set `-u` globally, but not to constantly turn it on and off.

Enabling `-u` globally will cause a lot of breakage, but then, that's kind of the point - we want to catch usage of undefined variables. I'm not sure doing it only within the setup script is really worth it.

OTOH, we could also just accept that the Bourne shell is a shitty language and no amount of `-e` / `-u` / ... will turn it into a safe language.
