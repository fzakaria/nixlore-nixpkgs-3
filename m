From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 11:19:42 +0000
Message-ID: <71684.rc340017428@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340017428
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -0,0 +1,266 @@
> [...]
> +          # Generate a pretty-printed log.
> +          xsltproc --output $out/log.html ${./test-driver/log2html.xsl} $out/log.xml
> +          ln -s ${./test-driver/logfile.css} $out/logfile.css
> +          ln -s ${./test-driver/treebits.js} $out/treebits.js
> +          ln -s ${jquery}/js/jquery.min.js $out/
> +          ln -s ${jquery}/js/jquery.js $out/
> +          ln -s ${jquery-ui}/js/jquery-ui.min.js $out/
> +          ln -s ${jquery-ui}/js/jquery-ui.js $out/

This can all be removed if we drop the XML logging.
