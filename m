From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkspiffs: init at 0.2.3
Date: Thu, 20 Sep 2018 18:01:17 +0000
Message-ID: <46674.rc219262276@nixpkgs.nixlore.dev>
In-Reply-To: <46674.patch.1c0d44a56e11@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev> <46674.patch.1c0d44a56e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674#discussion_r219262276
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +# The upstream has several named presets for CPPFLAGS whose names will be passed in buildConfigName.
> +
> +stdenv.mkDerivation rec {
> +  name = "mkspiffs-${version}";
> +  version = "0.2.3";
> +
> +  src = fetchgit {
> +    url = "https://github.com/igrr/mkspiffs";

Use `fetchFromGitHub` instead
