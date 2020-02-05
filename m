From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Wed, 05 Feb 2020 22:29:13 +0000
Message-ID: <79171.rc375544335@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r375544335
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtextstyle/default.nix b/pkgs/development/libraries/libtextstyle/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  sourceRoot = "${common.pname}-${common.version}/${pname}/";
> +
> +  outputs = [ "out" "doc" "info" ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  meta = with lib; {
> +    description = "add styling to programs that produce output to a console or terminal emulator window";

```suggestion
    description = "Console/terminal emulator text styling library";
```
