From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/debug.nix overhaul
Date: Tue, 03 Apr 2018 12:05:57 +0000
Message-ID: <38368.rc178800356@nixpkgs.nixlore.dev>
In-Reply-To: <38368.rc178786754@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev> <38368.rc178786754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368#discussion_r178800356
X-GitHub-Login: Profpatsch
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

done
