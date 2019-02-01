From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix electron crash when using file chooser dialog
Date: Fri, 01 Feb 2019 18:53:39 +0000
Message-ID: <55057.rc253160122@nixpkgs.nixlore.dev>
In-Reply-To: <55057.patch.bf36d566fc73@nixpkgs.nixlore.dev>
References: <55057@nixpkgs.nixlore.dev> <55057.patch.bf36d566fc73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55057#discussion_r253160122
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
> @@ -36,7 +36,16 @@ let
>        };
>      }.${stdenv.hostPlatform.system} or throwSystem;
>  
> -    buildInputs = [ unzip makeWrapper ];
> +    buildInputs = [
> +      unzip
> +      makeWrapper
> +      gtk3

Everything except gtk should go to `nativeBuildInputs` as they are run at build time.
