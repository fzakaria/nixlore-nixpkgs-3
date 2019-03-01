From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qstopmotion: 2.4.0 -> 2.4.1
Date: Fri, 01 Mar 2019 04:42:32 +0000
Message-ID: <56438.rc261477824@nixpkgs.nixlore.dev>
In-Reply-To: <56438.patch.4d64916b9672@nixpkgs.nixlore.dev>
References: <56438@nixpkgs.nixlore.dev> <56438.patch.4d64916b9672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56438#discussion_r261477824
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/qstopmotion/default.nix b/pkgs/applications/video/qstopmotion/default.nix
> @@ -4,12 +4,12 @@
> [...]
> -  version = "2.4.0";
> +  version = "2.4.1";
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/project/${pname}/Version_2_4_0/${name}-Source.tar.gz";
> -    sha256 = "0pbyq6nrr9g3crlsng660768167s0fybvcpzbfc0w9kkhs2jwrr2";
> +    url = "mirror://sourceforge/project/${pname}/Version_2_4_1/${name}-Source.tar.gz";

```suggestion
    url = "mirror://sourceforge/project/${pname}/Version_${builtins.replaceStrings ["."] ["_"] version}/${name}-Source.tar.gz";
```
One less thing to update each time; might also enable for automatic updates.
