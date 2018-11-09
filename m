From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Fri, 09 Nov 2018 08:55:01 +0000
Message-ID: <49866.rc232179061@nixpkgs.nixlore.dev>
In-Reply-To: <49866.patch.1e8d6d593ba5@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.patch.1e8d6d593ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r232179061
X-GitHub-Login: srhb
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

Can you explain what's going on here?
