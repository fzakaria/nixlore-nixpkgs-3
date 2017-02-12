From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Sun, 12 Feb 2017 20:25:40 +0000
Message-ID: <22710.c279245834@nixpkgs.nixlore.dev>
In-Reply-To: <22710@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#issuecomment-279245834
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, you changed qt55 to qt5 but your build inputs still use qt55.

-  buildInputs = [
-    cmake doxygen
-    imagemagick ffmpeg qt55.qtbase qt55.qtmultimedia swig python3 ruby
-    unittest-cpp cppzmq czmqpp
+  buildInputs =
+  [ pkgconfig cmake doxygen imagemagick ffmpeg qt55.qtbase qt55.qtmultimedia
+    swig python3 ruby unittest-cpp cppzmq czmqpp

So, what changed here actually?  A new dependency, or removed
dependency, or just noise?
