From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivation that depends on CGAL fails
Date: Wed, 10 Jul 2019 18:04:54 +0000
Message-ID: <61276.c510167838@nixpkgs.nixlore.dev>
In-Reply-To: <61276@nixpkgs.nixlore.dev>
References: <61276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61276#issuecomment-510167838
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by the way cgal specifies its build recipes [here](https://github.com/CGAL/cgal/blob/d3b9d89596ab78bc72e883d1afa423452e55c80f/Installation/cmake/modules/CGALConfig_install.cmake.in#L48). I've created a patch that gets rid of the `CGAL_INSTALL_PREFIX`, which works for me. i.e.

```
-set(CGAL_INCLUDE_DIRS  "${CGAL_INSTALL_PREFIX}/@CGAL_INSTALL_INC_DIR@" )
-set(CGAL_MODULES_DIR   "${CGAL_INSTALL_PREFIX}/@CGAL_INSTALL_CMAKE_DIR@" )
-set(CGAL_LIBRARIES_DIR "${CGAL_INSTALL_PREFIX}/@CGAL_INSTALL_LIB_DIR@" )
+set(CGAL_INCLUDE_DIRS  "@CGAL_INSTALL_INC_DIR@" )
+set(CGAL_MODULES_DIR   "@CGAL_INSTALL_CMAKE_DIR@" )
+set(CGAL_LIBRARIES_DIR "@CGAL_INSTALL_LIB_DIR@" )
```
Is this a cgal bug, or should this just be a patch in nixpkgs? If someone who knows more about nix and cmake than I do would like to weigh in, I'd be happy to make the corresponding pr.
