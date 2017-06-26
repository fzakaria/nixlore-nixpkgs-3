From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 20:31:04 +0000
Message-ID: <26805.rc124112596@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124078174@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124078174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124112596
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv
>  , fetchurl, alsaLib
> -, buildPlatform, hostPlatform
> +, hostPlatform

@Ericson2314 ```The "target platform" is black sheep. The other two intrinsically apply to all compiled software—or any build process with a notion of "build-time" followed by "run-time". The target platform only applies to programming tools, and even then only is a good for for some of them.``` Please remove the extra "for" here and make it "a black sheep" or simply say "is the exception", since you are now assuming that your audience is aware of the finer details of the English language without benefit.

Otherwise, I am happy to see documentation being written.
