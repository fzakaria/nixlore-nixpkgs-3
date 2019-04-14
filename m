From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: hackish script to compare JSON from Guix and Nix
Date: Sun, 14 Apr 2019 12:22:26 +0000
Message-ID: <26105.rc275154378@nixpkgs.nixlore.dev>
In-Reply-To: <26105.patch.2313488eb526@nixpkgs.nixlore.dev>
References: <26105@nixpkgs.nixlore.dev> <26105.patch.2313488eb526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26105#discussion_r275154378
X-GitHub-Login: bobvanderlinden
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

```suggestion
httpcon = httplib.HTTPSConnection('nixos.org')
```
