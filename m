From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_In_`lib/trivial/makeExtensible*`_allow_extender?= =?utf-8?q?s_to_refer_to_refixer_=E2=80=A6?=
Date: Sat, 17 Dec 2016 00:35:09 +0000
Message-ID: <20927.c267728964@nixpkgs.nixlore.dev>
In-Reply-To: <20927@nixpkgs.nixlore.dev>
References: <20927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20927#issuecomment-267728964
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess for the composition we could just accept multiple new `overlays` (as called in gentoo) which are new  `self: super:` phases in the pipeline.  Adding these `overlays` next to the config argument should help at extending nixpkgs is a modular-ish fashion.

I guess we could add both environment variable / list of paths, and load all overlays in the order in which they are listed.  Of course, if some argument are provided to nixpkgs, these overlays would take precedence.

This way, we have options to get rid of `packageOverrides`, and make `nixpkgs` slightly more modular and customizable by external repositories.

I will prototype this idea tomorrow.
