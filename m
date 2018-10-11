From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 21:48:32 +0000
Message-ID: <48180.rc224614984@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224436087@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224436087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224614984
X-GitHub-Login: dtzWill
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

Something like: `builtins.mapAttrs (n: v: v // { dep_name = n; }) { inherit rapidjson yaracpp ...; }`.
Shrug I'm not sure that's anything other than less clear ;). NVM.
