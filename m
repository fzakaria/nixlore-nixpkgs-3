From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Clean up dynamic linking with x86 multilib
Date: Thu, 28 Sep 2017 23:58:50 +0000
Message-ID: <29568.rc141763766@nixpkgs.nixlore.dev>
In-Reply-To: <29568.patch.fdbda216b186@nixpkgs.nixlore.dev>
References: <29568@nixpkgs.nixlore.dev> <29568.patch.fdbda216b186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29568#discussion_r141763766
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -71,8 +71,18 @@ declare -a libDirs
>  declare -A libs
>  relocatable=

It seems that `link32` may be left undefined. I'd suggest declaring it here and moving these declarations under the following comment.
