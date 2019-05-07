From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Tue, 07 May 2019 07:47:20 +0000
Message-ID: <61048.rc281509073@nixpkgs.nixlore.dev>
In-Reply-To: <61048@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#discussion_r281509073
X-GitHub-Login: Ma27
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

I originally added the patch as there was some more stuff to do that I managed to fix without the patch. I don't bother too much about small patches which is why I kept it.
But if everybody else agress, I can fix that :)
