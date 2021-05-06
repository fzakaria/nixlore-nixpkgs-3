From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: qt + glx broken / segfault / "Could not initialize GLX"
Date: Thu, 06 May 2021 15:48:26 +0000
Message-ID: <85866.c833630414@nixpkgs.nixlore.dev>
In-Reply-To: <85866@nixpkgs.nixlore.dev>
References: <85866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85866#issuecomment-833630414
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still relevant. I have the same problem on Ubuntu 20.04 with https://github.com/lopsided98/nix-ros-overlay when building ROS environment that contains `rviz`, with `nixpkgs 20.09`:
```sh
$ nix-shell
# to get rid of error
# qt.glx: qglx_findConfig: Failed to finding matching FBConfig...
$ export QT_XCB_GL_INTEGRATION=none 
$ rosrun rviz rviz
# ...
[  INFO]: rviz version 1.13.16
[  INFO]: compiled against Qt version 5.15.2
[  INFO]: compiled against OGRE version 1.9.0 (Ghadamon)
[  INFO]: Forcing OpenGL version 0.
Segmentation fault
```
