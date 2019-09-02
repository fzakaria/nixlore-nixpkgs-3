From: "dom96" <dom96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nim packages
Date: Mon, 02 Sep 2019 22:26:48 +0000
Message-ID: <67878.rc320051562@nixpkgs.nixlore.dev>
In-Reply-To: <67878.patch.b4ea95d19145@nixpkgs.nixlore.dev>
References: <67878@nixpkgs.nixlore.dev> <67878.patch.b4ea95d19145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67878#discussion_r320051562
X-GitHub-Login: dom96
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

Might be worth contributing this upstream? :)
