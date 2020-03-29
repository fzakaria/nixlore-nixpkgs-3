From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adr-tools: init at 3.0.0
Date: Sun, 29 Mar 2020 18:57:45 +0000
Message-ID: <57901.rc399838343@nixpkgs.nixlore.dev>
In-Reply-To: <57901.patch.a5e87ce91c27@nixpkgs.nixlore.dev>
References: <57901@nixpkgs.nixlore.dev> <57901.patch.a5e87ce91c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57901#discussion_r399838343
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adr-tools/Makefile.patch b/pkgs/tools/misc/adr-tools/Makefile.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 736a0db..68e4685 100644
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -17,7 +17,7 @@ $(BUILDDIR)/tests/%.output: tests/%.sh tests/%.expected $(SRC)
> + 	@rm -rf $(dir $@)/$*
> + 	@mkdir -p $(dir $@)/$*
> + 	@(cd $(dir $@)/$* && \
> +-	  PATH=/bin:/usr/bin:$(abspath src):$(abspath tests) \

For a single line fix ``substituteInPlace`` in the pre/postPatch phase might be less brittle and more concise.
