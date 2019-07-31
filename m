From: "tesq0" <tesq0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Wed, 31 Jul 2019 06:45:45 +0000
Message-ID: <65391.rc309060493@nixpkgs.nixlore.dev>
In-Reply-To: <65391.rc308979921@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev> <65391.rc308979921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#discussion_r309060493
X-GitHub-Login: tesq0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unity3d/base.nix b/pkgs/development/tools/unity3d/base.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper file getopt ];
> +
> +  src = source;
> +
> +  outputs = [ "out" ];
> +
> +  sourceRoot = ".";

removing `sourceRoot = ".";` breaks the build.
`outputs = [ "out" ];` is not needed though
