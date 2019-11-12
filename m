From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.3.0 -> 1.11.1
Date: Tue, 12 Nov 2019 00:08:05 +0000
Message-ID: <69279.rc344964950@nixpkgs.nixlore.dev>
In-Reply-To: <69279.rc344960363@nixpkgs.nixlore.dev>
References: <69279@nixpkgs.nixlore.dev> <69279.rc344960363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69279#discussion_r344964950
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/envoy/default.nix b/pkgs/tools/networking/envoy/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +      sed -e '/^FILE:@bazel_gazelle_go_repository_tools.*/d' -i $bazelOut/external/\@*.marker
> +
> +      # Remove the autoconf caches
> +      rm -rf $bazelOut/external/com_github_gperftools_gperftools/autom4te.cache
> +      sed -e '/^FILE:@com_github_gperftools_gperftools/autom4te.cache.*/d' -i $bazelOut/external/\@*.marker
> +    '';
> +
> +    sha256 = "1sq8qdbg8f94dbyc607xpq2yrhw61j3yxq6kggywp6fbbg89fh55";

It is possible there's other files that need to be cleaned in there.
