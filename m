From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 03 Dec 2026 00:48:14 +0000
Message-ID: <595697.rc4778292471@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4778292471
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203004814.m25DTsPBE0dIZ-guu_5YBRso7c2cP61DwRUJr5d92xo@z>

> diff --git a/pkgs/by-name/ve/verus/build-without-git-or-rustup.patch b/pkgs/by-name/ve/verus/build-without-git-or-rustup.patch
> @@ -0,0 +1,49 @@
> [...]
> +index 28052aa4..c059470c 100644
> +--- a/verus/build.rs
> ++++ b/verus/build.rs
> +@@ -1,6 +1,13 @@
> + use regex::Regex;
> + 
> + fn main() {
> ++    println!("cargo:rerun-if-env-changed=VARGO_TOOLCHAIN");

Upstream seems to be deprecating the Vargo build in favor of cargo ([link](https://github.com/verus-lang/verus/blob/main/BUILD.md#build-with-vargo)), so you can likely omit the Vargo build.
