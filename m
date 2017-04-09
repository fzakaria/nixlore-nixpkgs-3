From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dogpile_cache: 0.5.4 -> 0.6.2
Date: Sun, 09 Apr 2017 13:14:52 +0000
Message-ID: <24766.rc110541008@nixpkgs.nixlore.dev>
In-Reply-To: <24766.patch.5560384388d0@nixpkgs.nixlore.dev>
References: <24766@nixpkgs.nixlore.dev> <24766.patch.5560384388d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24766#discussion_r110541008
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dogpile.cache/default.nix b/pkgs/development/python-modules/dogpile.cache/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [ dogpile_core ];
> +  buildInputs = [ pytest ];
> +
> +  meta = {
> +    description = "A caching front-end based on the Dogpile lock";
> +    homepage = http://bitbucket.org/zzzeek/dogpile.cache;
> +    license = stdenv.licenses.bsd3;

Should be `stdenv.lib.licenses.bsd3`
