From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Tue, 07 May 2019 23:12:53 +0000
Message-ID: <61048.rc281863310@nixpkgs.nixlore.dev>
In-Reply-To: <61048@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#discussion_r281863310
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

Arch seems to do `--program-transform-name='s,^,b,'` as a `configureFlag`, Seems we should just do that since the executable probably should be called `byacc` anyway. (it is the packages name)
See also what fedora does https://src.fedoraproject.org/rpms/byacc/blob/master/f/byacc.spec#_37

##### train of thought is doing a substitution at a lower level :smile: 

@Ma27 does this sound correct to you?
