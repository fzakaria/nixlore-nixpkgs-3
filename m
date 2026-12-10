From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mkMautrixBridge: init
Date: Thu, 10 Dec 2026 03:40:22 +0000
Message-ID: <600133.rc4867139876@nixpkgs.nixlore.dev>
In-Reply-To: <600133.patch.cfd1c73b086c@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev> <600133.patch.cfd1c73b086c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133#discussion_r4867139876
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210034022.-UlH363MKYhLUHuM4nw6Imn_1g0DGEwDMlnsFTtF940@z>

> diff --git a/doc/build-helpers/special/mkmautrixbridge.section.md b/doc/build-helpers/special/mkmautrixbridge.section.md
> @@ -0,0 +1,88 @@
> [...]
> +
> +: The hash of the source fetched from GitHub.
> +  Not passed on to the derivation, so it can't be changed with `overrideAttrs`; override `src` instead.
> +
> +`withGoolm` (Boolean; _optional_)
> +
> +: Use goolm, an experimental pure-Go implementation of the Olm protocol, instead of libolm.
> +  The mautrix developers don't recommend goolm for production yet, but are interested in reports from people trying it.

```suggestion
: Use goolm, a pure-Go implementation of the Olm protocol, instead of the deprecated libolm.
  goolm will become the default in NixOS 27.05. To remain on libolm, set this to false.
```
