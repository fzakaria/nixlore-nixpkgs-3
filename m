From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.14 -> 2.14.1
Date: Wed, 20 Mar 2019 19:43:08 +0000
Message-ID: <57971.rc267514972@nixpkgs.nixlore.dev>
In-Reply-To: <57971.patch.655494495ac8@nixpkgs.nixlore.dev>
References: <57971@nixpkgs.nixlore.dev> <57971.patch.655494495ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57971#discussion_r267514972
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
> @@ -1,18 +1,26 @@
> [...]
> -    sha256 = "13bdwnwxa66c69lqhb02basff0aa6q1jhl7fgahcxmdy7snbmg37";
> +    sha256 = "0rnz61in715xgma6phvmn5bil618gic01f3kxzhcfgqsj2qx7l2b";
>    };
>  
>    cargoSha256 = "11s50qy1b833r2b5kr1wx9imi9h7s00c0hs36ricgbd0xw7n76hd";
>  
> -  prePatch = ''
> +  patches = [

This should work:

```suggestion
  cargoPatches = [
```
