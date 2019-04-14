From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: hackish script to compare JSON from Guix and Nix
Date: Sun, 14 Apr 2019 12:24:21 +0000
Message-ID: <26105.rc275154528@nixpkgs.nixlore.dev>
In-Reply-To: <26105.rc275154378@nixpkgs.nixlore.dev>
References: <26105@nixpkgs.nixlore.dev> <26105.rc275154378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26105#discussion_r275154528
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-guix-correlate.py b/maintainers/scripts/nix-guix-correlate.py
> @@ -0,0 +1,127 @@
> [...]
> +except:
> +	print >>sys.stderr, "Invalid GUIX JSON data"
> +	sys.exit(1)
> +
> +## NixOS exports the available packages in the stable channel
> +## (for example: 17.03) as JSON
> +## http://nixos.org/nixpkgs/packages.json.gz
> +httpcon = httplib.HTTPConnection('nixos.org')

Oh, duh. I probably should be rewriting the script anyway to Python 3
