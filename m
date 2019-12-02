From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 03:10:16 +0000
Message-ID: <51721.rc352405288@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc352399444@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc352399444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352405288
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,97 @@
> [...]
> +        mkdir -p $out/lib
> +        cp ./.libs/* $out/lib
> +        runHook postInstall
> +      '';
> +
> +      # Needed for some tests
> +      preCheck = ''
> +        AWKLIBPATH=${gawk}/lib/gawk

No. gawk itself should. This causes a problem when trying to do `nix-shell --pure -p gawk -p gawkextlib.json` i think gawk does some relative path searching when AWKLIBPATH is not defined, but as soon as you start defining it (and the tests in the select extension do), you need that in the path. 

Not sure if I should just add a setupHook to gawk itself.
