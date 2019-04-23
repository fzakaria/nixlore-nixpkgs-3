From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dedup: init at 1.0
Date: Tue, 23 Apr 2019 03:01:02 +0000
Message-ID: <59752.rc277503970@nixpkgs.nixlore.dev>
In-Reply-To: <59752.rc277449417@nixpkgs.nixlore.dev>
References: <59752@nixpkgs.nixlore.dev> <59752.rc277449417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59752#discussion_r277503970
X-GitHub-Login: dtzWill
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

I like it because I know it'll work without worrying about quoting/escaping, especially as derivation/builder details change.  At least it does in these simple cases, without requiring examination.

I'm not sure but it may not be appropriate when propagated through multiple scopes or certain things like `passAsFile`-- see #1846.

To me it feels more "direct" than a shell variable reference but I'm not sure how founded that is :).
