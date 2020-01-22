From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: enable on darwin
Date: Wed, 22 Jan 2020 03:43:23 +0000
Message-ID: <78002.rc369357955@nixpkgs.nixlore.dev>
In-Reply-To: <78002.rc368281492@nixpkgs.nixlore.dev>
References: <78002@nixpkgs.nixlore.dev> <78002.rc368281492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78002#discussion_r369357955
X-GitHub-Login: marsam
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

interesting, I assumed that GO111MODULE=on made network requests for the checksum database, but it does not seem the case here. 
I've removed the patch, thanks!
