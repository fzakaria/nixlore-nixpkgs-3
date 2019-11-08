From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hsqldb: 1.8.0 -> 2.5.0
Date: Fri, 08 Nov 2019 14:07:24 +0000
Message-ID: <70941.rc344188708@nixpkgs.nixlore.dev>
In-Reply-To: <70941.patch.bfbffd3c8288@nixpkgs.nixlore.dev>
References: <70941@nixpkgs.nixlore.dev> <70941.patch.bfbffd3c8288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70941#discussion_r344188708
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/hsqldb/default.nix b/pkgs/development/libraries/java/hsqldb/default.nix
> @@ -1,19 +1,36 @@
> [...]
> -    sha256 = "1v5dslwsqb7csjmi5g78pghsay2pszidvlzhyi79y18mra5iv3g9";
> +    url = "mirror://sourceforge/project/hsqldb/hsqldb/hsqldb_${underscoreMajMin}/hsqldb-${version}.zip";
> +    sha256 = "0s64w7qq5vayrzcmdhrdfmd6iqqv6x6fpiq9lpy2gva3dckv3q6j";
>    };
>  
> -  buildInputs = [ unzip
> -  ];
> +  buildInputs = [ unzip makeWrapper jre ];

```suggestion
  nativeBuildInputs = [ unzip makeWrapper ];
  buildInputs = [ jre ];
```
First two are needed only at build time (to unzip the sources and wrap the binaries, while only `jre` is needed at runtime.
