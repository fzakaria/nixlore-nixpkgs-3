From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 10:34:35 +0000
Message-ID: <72889.rc345128268@nixpkgs.nixlore.dev>
In-Reply-To: <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345128268
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "0fcl79ndaziwd8d74mk1lsijz34p2inn64b4b4am3wsyk184brzq";
> +  };
> +
> +  passthru.updateScript = with builtins; writeScript "copy-runtime-nix.sh" ''
> +    #!${runtimeShell}
> +    cp ${src}/nix/runtime.nix ${toString ./runtime.nix}
> +    cp ${src}/nix/runtime-closure.nix.template ${toString ./runtime-closure.nix.template}
> +  '';

please add a `passthru.tests.lorri = nixosTests.lorri` here too, so people can build `lorri.tests` (see the bazel and gitlab packages for other examples).
