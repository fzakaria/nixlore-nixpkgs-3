From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps: enable systemd support when available
Date: Thu, 19 Jul 2018 15:43:53 +0000
Message-ID: <43817.c406322757@nixpkgs.nixlore.dev>
In-Reply-To: <43817@nixpkgs.nixlore.dev>
References: <43817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43817#issuecomment-406322757
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something strange happens with this change, it can be seen in GrahamcOfBorg error message above. And it actually breaks nixos VM tests, with the same message.

I've tried to look into this a bit, and it looks like things like `fetchzip` and `fetchpatch` are getting `fetchurlBoot` instead of full-fledged `fetchurl` (where support for all the fancy options really is).
