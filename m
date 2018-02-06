From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Tue, 06 Feb 2018 17:14:08 +0000
Message-ID: <34351.rc166376149@nixpkgs.nixlore.dev>
In-Reply-To: <34351.patch.f620b1b693ec@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.patch.f620b1b693ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r166376149
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -45,8 +53,10 @@ let
>    } // features) kernelPatches;
>  
>    config = import ./common-config.nix {
> -    inherit stdenv version extraConfig;
> -    kernelPlatform = hostPlatform;
> +    inherit stdenv version ;
> +    # append extraConfig for backwards compatibility but also means the user can't override the kernelExtraConfig part
> +    extraConfig = extraConfig + lib.optionalString (hostPlatform ? kernelExtraConfig ) hostPlatform.kernelExtraConfig;

@teto great change, I didn't even notice this before :). `kernelExtraConfig` isn't used anywhere, so let's definitely get rid of that!
