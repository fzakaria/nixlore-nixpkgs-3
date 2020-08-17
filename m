From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Mon, 17 Aug 2020 08:41:42 +0000
Message-ID: <85103.rc471329588@nixpkgs.nixlore.dev>
In-Reply-To: <85103.rc471136201@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev> <85103.rc471136201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#discussion_r471329588
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
> @@ -0,0 +1,294 @@
> [...]
> +      )
> +    )
> +      envInfo
> +    );
> +    # Useful for debugging, not evaluated if not used.
> +    linkCmds_ = builtins.trace "linkCmds is ${builtins.toJSON linkCmds}" linkCmds;
> +  in
> +  symlinkJoin {

Right.. Extra commands should be at `postBuild` for that to work. I wonder whether it'd be worth the effort to write something generic, or make `wrapGeneric` accept a `extraBuildCommands` string.
