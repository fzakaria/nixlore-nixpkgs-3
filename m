From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Tue, 20 Nov 2018 17:02:27 +0000
Message-ID: <48423.rc235088818@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235088818
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,108 @@
> [...]
> +EOF
> +  exit 1
> +}
> +
> +die() { echo "$*" >&2; exit 1; }
> +
> +do_setup() {
> +  declare -n options_src=$1; shift

Given that you declare global variables in the function (so no reentrability), and apparently always call it with `options` as the first argument, is nameref worth it?
