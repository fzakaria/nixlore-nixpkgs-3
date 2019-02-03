From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bazel-remote as a go package and a nixos module
Date: Sun, 03 Feb 2019 17:11:35 +0000
Message-ID: <54996.rc253310577@nixpkgs.nixlore.dev>
In-Reply-To: <54996.patch.37558a2c5c2c@nixpkgs.nixlore.dev>
References: <54996@nixpkgs.nixlore.dev> <54996.patch.37558a2c5c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54996#discussion_r253310577
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bazel-remote/default.nix b/pkgs/servers/bazel-remote/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  goPackagePath = "github.com/buchgr/bazel-remote";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/buchgr/bazel-remote;
> +    description = "A remote HTTP/1.1 cache for Bazel https://bazel.build";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.shmish111 ];
> +    platforms = platforms.all;

No need to add platforms, `buildGoPackage` does that automatically.
