From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 11:57:51 +0000
Message-ID: <71684.rc340032396@nixpkgs.nixlore.dev>
In-Reply-To: <71684.rc340017428@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.rc340017428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340032396
X-GitHub-Login: tfc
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

I did not yet take into consideration to drop the XML logging - just ported it to work exactly the same in the python version. Are there any constraints for an alternative implementation without xml from how people use/read this logs?
