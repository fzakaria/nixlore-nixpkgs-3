From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Tue, 07 May 2019 22:03:06 +0000
Message-ID: <61048.rc281846738@nixpkgs.nixlore.dev>
In-Reply-To: <61048@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#discussion_r281846738
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zmap/0001-The-byacc-binary-in-nixpkgs.byacc-is-named-yacc.patch b/pkgs/tools/security/zmap/0001-The-byacc-binary-in-nixpkgs.byacc-is-named-yacc.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/src/CMakeLists.txt
> ++++ b/src/CMakeLists.txt
> +@@ -192,7 +192,7 @@ add_custom_command(OUTPUT parser.c
> + )
> + else()
> + add_custom_command(OUTPUT parser.c
> +-    COMMAND byacc -d -o "${CMAKE_CURRENT_BINARY_DIR}/parser.c" "${CMAKE_CURRENT_SOURCE_DIR}/parser.y"
> ++    COMMAND yacc -d -o "${CMAKE_CURRENT_BINARY_DIR}/parser.c" "${CMAKE_CURRENT_SOURCE_DIR}/parser.y"

I'm strong supporter here of a patch because of what kind of failure it would give as compared to `substituteInPlace` where it may build without the substitution. A patch will just fail to apply.
