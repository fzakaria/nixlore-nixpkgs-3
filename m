From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nim packages
Date: Tue, 03 Sep 2019 09:03:27 +0000
Message-ID: <67878.rc320164967@nixpkgs.nixlore.dev>
In-Reply-To: <67878.rc320051562@nixpkgs.nixlore.dev>
References: <67878@nixpkgs.nixlore.dev> <67878.rc320051562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67878#discussion_r320164967
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-modules/nimble/json.patch b/pkgs/development/nim-modules/nimble/json.patch
> @@ -0,0 +1,156 @@
> [...]
> +index c54b97d..ab02590 100644
> +--- a/src/nimblepkg/packageinfo.nim
> ++++ b/src/nimblepkg/packageinfo.nim
> +@@ -427,6 +427,17 @@ proc echoPackage*(pkg: Package) =
> +     if pkg.web.len > 0:
> +       echo("  website:     " & pkg.web)
> + 
> ++func json*(pkg: Package): JsonNode =

Yes, I tried to format the patch for a clean PR, but I'd like to tinker a bit more before I do that.
