From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/debug.nix overhaul
Date: Tue, 03 Apr 2018 11:04:00 +0000
Message-ID: <38368.rc178786754@nixpkgs.nixlore.dev>
In-Reply-To: <38368.patch.0d3d0fdd50bf@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev> <38368.patch.0d3d0fdd50bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368#discussion_r178786754
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -76,6 +78,15 @@ rec {
> [...]
> +    trace ( "Warning: `traceXMLVal` is deprecated "
> +          + "and will be removed in the next release." )
> +    (trace (builtins.toXML x) x);
> +  traceXMLValMarked = str: x:
> +    trace ( "Warning: `traceXMLValMarked` is deprecated "
> +          + "and will be removed in the next release." )
> +    (trace (str + builtins.toXML x) x);
> +

These need release notes.
