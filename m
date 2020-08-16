From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Sun, 16 Aug 2020 17:13:57 +0000
Message-ID: <85103.rc471136201@nixpkgs.nixlore.dev>
In-Reply-To: <85103.patch.2aacb90748d2@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev> <85103.patch.2aacb90748d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#discussion_r471136201
X-GitHub-Login: jtojnar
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

One disadvantage of `symlinkJoin` is that when absolute path is used in an entry point (e.g. desktop files, systemd services…), it will launch the unwrapped program.
