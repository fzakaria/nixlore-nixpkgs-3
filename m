From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodelife: init at 0.8.3.93
Date: Tue, 20 Aug 2019 15:48:11 +0000
Message-ID: <67067.rc315767422@nixpkgs.nixlore.dev>
In-Reply-To: <67067.patch.8492dfeaba25@nixpkgs.nixlore.dev>
References: <67067@nixpkgs.nixlore.dev> <67067.patch.8492dfeaba25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67067#discussion_r315767422
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kodelife/default.nix b/pkgs/applications/graphics/kodelife/default.nix
> @@ -0,0 +1,53 @@
> +{ stdenv
> +, fetchzip
> +, alsaLib
> +, glib
> +, gst_all_1
> +, libGLU_combined
> +, xlibs

Clicking through to Details on the aliases check, we can see:

> anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/pkgs/applications/graphics/kodelife/default.nix:1:1 called without required argument 'xlibs', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/lib/customisation.nix:69:12

 specifically, 

> called without required argument 'xlibs'

indicating `xlibs` is an alias: https://github.com/NixOS/nixpkgs/blob/6576162fe9e6ddaf1df95429b8462e84a2ef1c06/pkgs/top-level/aliases.nix#L387
