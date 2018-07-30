From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: split outputs and run tests
Date: Mon, 30 Jul 2018 12:05:08 +0000
Message-ID: <44166.rc206107779@nixpkgs.nixlore.dev>
In-Reply-To: <44166.rc205978643@nixpkgs.nixlore.dev>
References: <44166@nixpkgs.nixlore.dev> <44166.rc205978643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44166#discussion_r206107779
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
>      sha256="0g29kyz4ykasdcrb0zmbrp2jqs9kv1wz9swx849i2d1ncknbzln4";
>    };
>  
> +  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];

> changing the default output is confusing and out is empty.

Yeah, because the binaries should go to `bin`. I’d leave out `out`, if nixpkgs actually supported that. I don’t see how it’s confusing, though.
