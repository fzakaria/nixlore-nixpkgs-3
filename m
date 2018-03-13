From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 13 Mar 2018 10:07:12 +0000
Message-ID: <36902.rc174073620@nixpkgs.nixlore.dev>
In-Reply-To: <36902.rc174073434@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.rc174073434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r174073620
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/noLn.patch b/pkgs/applications/gis/grass/noLn.patch
> @@ -0,0 +1,36 @@
> [...]
> +--- a/include/Make/Install.make
> ++++ b/include/Make/Install.make
> +@@ -118,7 +118,7 @@ real-install: | $(INST_DIR) $(UNIX_BIN)
> + 
> + ifneq ($(findstring darwin,$(ARCH)),)
> + 	@# enable OSX Help Viewer
> +-	@/bin/ln -sfh "$(INST_DIR)/docs/html" /Library/Documentation/Help/GRASS-$(GRASS_VERSION_MAJOR).$(GRASS_VERSION_MINOR)
> ++	#@/bin/ln -sfh "$(INST_DIR)/docs/html" /Library/Documentation/Help/GRASS-$(GRASS_VERSION_MAJOR).$(GRASS_VERSION_MINOR)

Yes it is commented out. I can remove it completely as well, I was just trying to make the least change possible.
