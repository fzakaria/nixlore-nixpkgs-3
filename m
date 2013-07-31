From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixed a patch which was rejected, i wonder why it was still there...
Date: Wed, 31 Jul 2013 19:19:56 +0000
Message-ID: <795.c21888244@nixpkgs.nixlore.dev>
In-Reply-To: <795@nixpkgs.nixlore.dev>
References: <795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/795#issuecomment-21888244
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at http://www.cmake.org/Wiki/CMake_RPATH_handling and using nix-shell this seems to fix it.

+# add the automatically determined parts of the RPATH
+# which point to directories outside the build tree to the install RPATH
+SET(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)
