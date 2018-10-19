From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Fri, 19 Oct 2018 20:29:02 +0000
Message-ID: <16752.rc226772696@nixpkgs.nixlore.dev>
In-Reply-To: <16752.patch.f822b93e0558@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev> <16752.patch.f822b93e0558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#discussion_r226772696
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12263,6 +12263,19 @@ in
> [...]
> +  # Oracle JDK is recommended upstream, but unfree and requires a manual
> +  # download. OpenJDK is straightforward, but may suffer from compatibility
> +  # problems e.g. https://code.google.com/p/android/issues/detail?id=174496.
> +  # To use Oracle JDK add an override to ~/.nixpkgs/config.nix:
> +  # {
> +  #   packageOverrides = pkgs: {
> +  #     android-studio = pkgs.android-studio.override {
> +  #       jdk = pkgs.oraclejdk8;

We can probably remove this warning. Openjdk seems to be the gold standard now.
