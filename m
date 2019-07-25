From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installShellFiles: init
Date: Thu, 25 Jul 2019 21:06:49 +0000
Message-ID: <65211.rc307501320@nixpkgs.nixlore.dev>
In-Reply-To: <65211.patch.b9369d14ffaa@nixpkgs.nixlore.dev>
References: <65211@nixpkgs.nixlore.dev> <65211.patch.b9369d14ffaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65211#discussion_r307501320
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/install-shell-files/default.nix b/pkgs/build-support/install-shell-files/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      #    fish = "share/completions/foobar.fish";
> +      #  }
> +      let
> +        escape = arg: lib.replaceStrings ["\\" "\n"] ["\\\\" "\\n"] arg;
> +      in
> +      lib.concatStrings (lib.attrsets.mapAttrsToList (name: value:
> +        lib.strings.concatMapStrings (path: "${escape name}=${escape path}\n") (lib.lists.toList value)
> +      ) arg);

I'm thinking I should tweak this so it just tacks on a `__tostring` attribute that does the actual conversion. That way you can query the structured shell completions on the Nix side and it only produces the Bash version when serialized into the environment.
