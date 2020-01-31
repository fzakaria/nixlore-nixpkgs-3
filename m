From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: Add macOS warning patch
Date: Fri, 31 Jan 2020 20:35:34 +0000
Message-ID: <78820.rc373674088@nixpkgs.nixlore.dev>
In-Reply-To: <78820.patch.c0d1f26d42b4@nixpkgs.nixlore.dev>
References: <78820@nixpkgs.nixlore.dev> <78820.patch.c0d1f26d42b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78820#discussion_r373674088
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -11,7 +11,15 @@ stdenv.mkDerivation rec {
> [...]
>      ./absolute-paths.diff
>      ./gettext.git-2336451ed68d91ff4b5ae1acbc1eca30e47a86a9.patch
> -  ];
> +  ]
> +  # HACK: Since this is merely a UX fix, to minimise rebuilds only patch
> +  #       the final library.
> +  #       Remove the entire thing when updating to the next release.
> +  ++ lib.optional (stdenv.isDarwin && !(lib.hasPrefix "bootstrap" stdenv.name))

This doesn't really reduce rebuilds in a meaningful way and is kind of hacky IMHO. Introducing something like #43439 would enable moving more of this logic out of the stdenv stages, but as it stands this belongs more in the stdenv stages.
