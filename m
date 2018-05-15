From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] thin-provisioning-tools: 0.7.5 -> 0.7.6, fix w/musl, enable parallel
Date: Tue, 15 May 2018 19:06:17 +0000
Message-ID: <40559.rc188402262@nixpkgs.nixlore.dev>
In-Reply-To: <40559.rc188388864@nixpkgs.nixlore.dev>
References: <40559@nixpkgs.nixlore.dev> <40559.rc188388864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40559#discussion_r188402262
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thin-provisioning-tools/default.nix b/pkgs/tools/misc/thin-provisioning-tools/default.nix
> @@ -2,19 +2,26 @@
> [...]
> 
>    nativeBuildInputs = [ autoreconfHook ];
> 
>    buildInputs = [ expat libaio boost ];
> 
> +  postPatch = stdenv.lib.optional stdenv.hostPlatform.isMusl ''
> +    sed -i -e '/PAGE_SIZE/d' -e '1i#include <limits.h>' \
> +      block-cache/io_engine.h unit-tests/io_engine_t.cc

Aye aye, sounds good! Just pushed commit that uses patch + comments explaining the changes.
