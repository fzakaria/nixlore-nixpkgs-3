From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osquery: init at 2.5.2
Date: Thu, 13 Jul 2017 07:18:31 +0000
Message-ID: <27347.rc127143721@nixpkgs.nixlore.dev>
In-Reply-To: <27347.patch.232c34b8f42a@nixpkgs.nixlore.dev>
References: <27347@nixpkgs.nixlore.dev> <27347.patch.232c34b8f42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27347#discussion_r127143721
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/misc.patch b/pkgs/tools/system/osquery/misc.patch
> @@ -0,0 +1,187 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -125,14 +125,13 @@ else()
> +     set(CXX_COMPILE_FLAGS "${CXX_COMPILE_FLAGS} -std=c++14 -stdlib=libc++")
> +   else()
> +     set(LINUX TRUE)
> +-    set(CXX_COMPILE_FLAGS "${CXX_COMPILE_FLAGS} -std=c++14 -stdlib=libstdc++")
> ++    set(CXX_COMPILE_FLAGS "${CXX_COMPILE_FLAGS} -std=c++14")

What was the problem with `libstdc++` in nixos? It might also helpful to add a comment so future maintainer have an easier job.
