From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple change to `mkDerivation` to make it hard to accidentally get a huge closure
Date: Tue, 09 Feb 2016 21:46:59 +0000
Message-ID: <12898.c182091635@nixpkgs.nixlore.dev>
In-Reply-To: <12898@nixpkgs.nixlore.dev>
References: <12898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12898#issuecomment-182091635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such a single special case? On some platforms libstdc++ and such libs aren't even split away from `cc`. It might be easier to create closure-size "tests", e.g. impose a hard limit on the size of certain (interesting) closures. Hydra nicely graphs sizes over time for quite a long now, but I suppose hardly anyone checks those.

A creeping problem with (dis)allowed references: we don't allow to have per-output restrictions, only conditions on all outputs at once. (Same for hydra's graphs, actually.)
