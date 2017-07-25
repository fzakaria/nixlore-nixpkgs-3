From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osquery: init at 2.5.2
Date: Tue, 25 Jul 2017 01:31:02 +0000
Message-ID: <27347.rc129194289@nixpkgs.nixlore.dev>
In-Reply-To: <27347.rc127143721@nixpkgs.nixlore.dev>
References: <27347@nixpkgs.nixlore.dev> <27347.rc127143721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27347#discussion_r129194289
X-GitHub-Login: cstrahan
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

No; we're not mixing different standard libs, so everything should be fine.
