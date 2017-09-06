From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Coq 8.7 beta1
Date: Wed, 06 Sep 2017 15:25:57 +0000
Message-ID: <29052.c327520070@nixpkgs.nixlore.dev>
In-Reply-To: <29052@nixpkgs.nixlore.dev>
References: <29052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29052#issuecomment-327520070
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks !!

I do not like much the first commit: it changes without necessity working packages.

You can fetch the sources of the latest Coq version at the following address: https://coq.inria.fr/distrib/V8.7+beta1/files/V8.7+beta1.tar.gz

You can use the `urls` argument of `fetchurl` (instead of the currently used `url`) to accommodate for the two URL patterns. Note that since `fetchurl` is fixed-output, changing its argument does not change its result.

Also, you may want to add a `coqPackages_8_7`. Maybe it is a bit early however as many of these packages, I suspect, would be broken.
