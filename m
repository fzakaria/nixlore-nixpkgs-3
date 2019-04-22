From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dedup: init at 1.0
Date: Mon, 22 Apr 2019 21:45:28 +0000
Message-ID: <59752.rc277449417@nixpkgs.nixlore.dev>
In-Reply-To: <59752.patch.ea5f38eea11e@nixpkgs.nixlore.dev>
References: <59752@nixpkgs.nixlore.dev> <59752.patch.ea5f38eea11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59752#discussion_r277449417
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/dedup/default.nix b/pkgs/tools/backup/dedup/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchurl {
> +    url = "https://dl.2f30.org/releases/${pname}-${version}.tar.gz";
> +    sha256 = "0wd4cnzhqk8l7byp1y16slma6r3i1qglwicwmxirhwdy1m7j5ijy";
> +  };
> +
> +  makeFlags = [
> +    "CC:=$(CC)"
> +    "PREFIX=${placeholder "out"}"

What is the advantage of `${placeholder "out"}` to `$out`?
(Not a request for change - I just don't know)
