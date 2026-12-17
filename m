From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk_11: dotnet 11 breaks all debuggers (to varying degrees) due to faulty patching of symbols from `libunwind` in `libmscordaccore.so`
Date: Thu, 17 Dec 2026 17:19:09 +0000
Message-ID: <563805.c7814376365@nixpkgs.nixlore.dev>
In-Reply-To: <563805@nixpkgs.nixlore.dev>
References: <563805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563805#issuecomment-7814376365
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a linker order thing.  I'm not sure why it's not happening upstream.  It might be dependent on the linker being used.  I can work around it like this:

```patch
--- a/src/runtime/src/coreclr/dlls/mscordac/CMakeLists.txt
+++ b/src/runtime/src/coreclr/dlls/mscordac/CMakeLists.txt
@@ -178,6 +178,13 @@ if(CLR_CMAKE_HOST_WIN32)
         ${STATIC_MT_VCRT_LIB}
     )
 else(CLR_CMAKE_HOST_WIN32)
+
+if (CLR_CMAKE_HOST_UNIX)
+    list(APPEND COREDAC_LIBRARIES
+        coreclrpal_dac
+    )
+endif (CLR_CMAKE_HOST_UNIX)
+
     list(APPEND COREDAC_LIBRARIES
         mscorrc
         coreclrpal
@@ -191,12 +198,6 @@ if(CLR_CMAKE_HOST_WIN32 AND CLR_CMAKE_TARGET_UNIX)
     )
 endif(CLR_CMAKE_HOST_WIN32 AND CLR_CMAKE_TARGET_UNIX)

-if (CLR_CMAKE_HOST_UNIX)
-    list(APPEND COREDAC_LIBRARIES
-        coreclrpal_dac
-    )
-endif (CLR_CMAKE_HOST_UNIX)
-
 target_link_libraries(mscordaccore PRIVATE ${COREDAC_LIBRARIES})

 esrp_sign(mscordaccore)
```
