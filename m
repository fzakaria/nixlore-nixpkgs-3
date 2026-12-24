From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.graph-tool: 3.9 -> 4.6
Date: Thu, 24 Dec 2026 21:42:54 +0000
Message-ID: <599838.rc5050405181@nixpkgs.nixlore.dev>
In-Reply-To: <599838.rc5047384018@nixpkgs.nixlore.dev>
References: <599838@nixpkgs.nixlore.dev> <599838.rc5047384018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599838#discussion_r5050405181
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
> @@ -32,15 +36,20 @@ let
>      enablePython = true;
>      inherit python;
>    };
> +  # use thread-safe variant of nauty
> +  nauty' = nauty.overrideAttrs (prevAttrs: {
> +    buildFlags = (prevAttrs.buildFlags or [ ]) ++ [ "TLSlibs" ];
> +    installFlags = (prevAttrs.installFlags or [ ]) ++ [ "TLSinstall" ];
> +  });

Done!
