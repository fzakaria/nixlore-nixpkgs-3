From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: Simplify unit script names
Date: Fri, 17 Apr 2020 10:36:27 +0000
Message-ID: <85428.rc410139606@nixpkgs.nixlore.dev>
In-Reply-To: <85428.rc410110799@nixpkgs.nixlore.dev>
References: <85428@nixpkgs.nixlore.dev> <85428.rc410110799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85428#discussion_r410139606
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -201,8 +201,13 @@ let
>      ];
>  
>    makeJobScript = name: text:
> -    let mkScriptName =  s: "unit-script-" + (replaceChars [ "\\" "@" ] [ "-" "_" ] (shellEscape s) );
> -    in  pkgs.writeTextFile { name = mkScriptName name; executable = true; inherit text; };
> +    let
> +      scriptName = replaceChars [ "\\" "@" ] [ "-" "_" ] (shellEscape name);
> +      out = pkgs.writeShellScriptBin scriptName ''

Oh, yes, I meant to remove it, thanks.
