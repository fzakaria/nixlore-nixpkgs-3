From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Fri, 09 Nov 2018 13:46:33 +0000
Message-ID: <49866.rc232257373@nixpkgs.nixlore.dev>
In-Reply-To: <49866.rc232179061@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.rc232179061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r232257373
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/0000-fix-SPDK-build-env.patch b/pkgs/tools/filesystems/ceph/0000-fix-SPDK-build-env.patch
> @@ -0,0 +1,11 @@
> +--- a/cmake/modules/BuildSPDK.cmake	2018-08-09 09:22:34.950684960 +0200
> ++++ b/cmake/modules/BuildSPDK.cmake	2018-08-09 09:21:59.986964224 +0200
> +@@ -16,7 +16,7 @@
> +     # unset $CFLAGS, otherwise it will interfere with how SPDK sets
> +     # its include directory.
> +     # unset $LDFLAGS, otherwise SPDK will fail to mock some functions.
> +-    BUILD_COMMAND env -i PATH=$ENV{PATH} CC=${CMAKE_C_COMPILER} $(MAKE) EXTRA_CFLAGS="-fPIC"
> ++    BUILD_COMMAND env PATH=$ENV{PATH} CC=${CMAKE_C_COMPILER} $(MAKE) EXTRA_CFLAGS="-fPIC" C_OPT="-mssse3"

They clean up the environment a bit too well here, removing some Nix specific thing needed to build. I forget what, of course, I'll see if I can't reconstruct it and leave a comment. Our environment doesn't include any interfering LDFLAGS, so starting afresh is unnecessary. The `-mssse3` flag is courtesy of the nixpkgs build of spdk, which rightfully notes it won't build without it.
