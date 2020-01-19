From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: enable on darwin
Date: Sun, 19 Jan 2020 10:05:01 +0000
Message-ID: <78002.rc368281492@nixpkgs.nixlore.dev>
In-Reply-To: <78002@nixpkgs.nixlore.dev>
References: <78002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78002#discussion_r368281492
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/disable-go-module-mode.patch b/pkgs/applications/virtualization/podman/disable-go-module-mode.patch
> @@ -0,0 +1,31 @@
> [...]
> +index a5265653..1585d04c 100644
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -34,10 +34,6 @@ BUILDTAGS ?= \
> + 	varlink
> +
> + GO_BUILD=$(GO) build
> +-# Go module support: set `-mod=vendor` to use the vendored sources

The `-mod=vendor` should ensure that we do always use the vendored dependencies. So I’m wondering if we really need this patch at all.
