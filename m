From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 02:55:57 +0000
Message-ID: <66540.rc313203147@nixpkgs.nixlore.dev>
In-Reply-To: <66540.patch.7414b7d7a913@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.patch.7414b7d7a913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313203147
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seadrive-gui/fix_webkit_webengine.patch b/pkgs/applications/networking/seadrive-gui/fix_webkit_webengine.patch
> @@ -0,0 +1,12 @@
> [...]
> +index c952008..f4afb47 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -181,6 +181,7 @@ ENDIF()
> + 
> + SET(USE_QT_LIBRARIES
> +     Core Gui Widgets LinguistTools Network Test
> ++    ${WEBKIT_NAME} ${WEBKIT_WIDGETS_NAME}

Where is this patch from? It is preferred to reference patches with `fetchpatch` instead of including locally in our tree, if possible.
