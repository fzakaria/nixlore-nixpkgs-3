From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 19:32:04 +0000
Message-ID: <48180.rc224576941@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224436087@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224436087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224576941
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> +    (keystone // { dep_name = "keystone"; })
> +    (libdwarf // { dep_name = "libdwarf"; })
> +    (llvm // { dep_name = "llvm"; })
> +    (pelib // { dep_name = "pelib"; })
> +    (rapidjson // { dep_name = "rapidjson"; })
> +    (tinyxml2 // { dep_name = "tinyxml2"; })
> +    (yaracpp // { dep_name = "yaracpp"; })
> +    (yaramod // { dep_name = "yaramod"; })

If we want to keep the checking code (which I do since it hopefully will make updates easier or at least half-updates harder), I don't know how. I could only think of doing this in a bash script like `for dir in deps/*`, but then we couldn't access the `${dep.rev}`. Any idea?
