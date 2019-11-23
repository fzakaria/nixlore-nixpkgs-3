From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rocksdb: Build with MinGW
Date: Sat, 23 Nov 2019 17:41:51 +0000
Message-ID: <73316.rc349881980@nixpkgs.nixlore.dev>
In-Reply-To: <73316.patch.ca7643629819@nixpkgs.nixlore.dev>
References: <73316@nixpkgs.nixlore.dev> <73316.patch.ca7643629819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73316#discussion_r349881980
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/mcfgthreads-no-pthread.patch b/pkgs/tools/compression/zstd/mcfgthreads-no-pthread.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/programs/Makefile
> ++++ b/programs/Makefile
> +@@ -107,7 +107,7 @@ HAVE_THREAD := $(shell [ "$(HAVE_PTHREAD)" -eq "1" -o -n "$(filter Windows%,$(OS
> + ifeq ($(HAVE_THREAD), 1)
> + THREAD_MSG := ==> building with threading support
> + THREAD_CPP := -DZSTD_MULTITHREAD
> +-THREAD_LD := -pthread
> ++THREAD_LD :=

CC @lhmouse
