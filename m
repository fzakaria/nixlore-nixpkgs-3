From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freerdpUnstable build error
Date: Thu, 14 May 2015 09:20:50 +0000
Message-ID: <7841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7841
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this is happening when trying to build `freerdpUnstable`, I'm not sure what the reason is that it can't find `gstreamer` so I'm going to report it as an issue. There has been a beta9 update since then by the way. Thanks!

```
-- checking for module 'gstreamer-1.0'
--   package 'gstreamer-1.0' not found
-- checking for module 'gstreamer-base-1.0'
--   package 'gstreamer-base-1.0' not found
-- checking for module 'gstreamer-app-1.0'
--   package 'gstreamer-app-1.0' not found
-- checking for module 'gstreamer-audio-1.0'
--   package 'gstreamer-audio-1.0' not found
-- checking for module 'gstreamer-fft-1.0'
--   package 'gstreamer-fft-1.0' not found
-- checking for module 'gstreamer-pbutils-1.0'
--   package 'gstreamer-pbutils-1.0' not found
-- checking for module 'gstreamer-video-1.0'
--   package 'gstreamer-video-1.0' not found
-- Could NOT find GSTREAMER_1_0 (missing:  GSTREAMER_1_0_LIBRARIES GSTREAMER_1_0_INCLUDE_DIRS) 
CMake Warning at cmake/FindFeature.cmake:46 (message):
      feature GStreamer_1_0 was requested but could not be found! ON / FALSE
Call Stack (most recent call first):
  CMakeLists.txt:504 (find_feature)


-- Skipping optional feature JPEG for codec (use JPEG library)
--     Enable feature JPEG using "-DWITH_JPEG=ON"
-- Skipping optional feature GSM for codec (GSM audio codec library)
--     Enable feature GSM using "-DWITH_GSM=ON"
-- Skipping optional feature IPP for performance (Intel Integrated Performance Primitives library)
--     Enable feature IPP using "-DWITH_IPP=ON"
-- FreeRDP GIT
CMake Warning at winpr/CMakeLists.txt:82 (export):
  Cannot create package registry file:

    /homeless-shelter/.cmake/packages/winpr/a995248e89e614f61fc6d45f7162a6c5

  No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7841
