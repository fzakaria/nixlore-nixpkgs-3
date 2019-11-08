From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hsqldb: 1.8.0 -> 2.5.0
Date: Fri, 08 Nov 2019 00:00:49 +0000
Message-ID: <70941.rc343935368@nixpkgs.nixlore.dev>
In-Reply-To: <70941.patch.bfbffd3c8288@nixpkgs.nixlore.dev>
References: <70941@nixpkgs.nixlore.dev> <70941.patch.bfbffd3c8288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70941#discussion_r343935368
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/hsqldb/default.nix b/pkgs/development/libraries/java/hsqldb/default.nix
> @@ -1,19 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "hsqldb";
> +  version = "2.5.0";
>  
>    src = fetchurl {
> -    url = mirror://sourceforge/hsqldb/hsqldb_1_8_0_9.zip;
> -    sha256 = "1v5dslwsqb7csjmi5g78pghsay2pszidvlzhyi79y18mra5iv3g9";
> +    url = "mirror://sourceforge/project/hsqldb/hsqldb/hsqldb_2_5/hsqldb-${version}.zip";

You could define
```nix
  underscoreMajMin = stdenv.lib.strings.replaceChars ["."] ["_"] (stdenv.lib.versions.majorMinor version);
```
just above after `version` and then
```nix
    url = "mirror://sourceforge/project/hsqldb/hsqldb/hsqldb_${underscoreMajMin}/hsqldb-${version}.zip";
```

So future updates could be automated, even when minor version number will get bumped.
