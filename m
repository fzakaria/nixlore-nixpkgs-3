From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.spook: 5.12.0 -> 6.1.0
Date: Mon, 21 Dec 2026 21:43:27 +0000
Message-ID: <605311.rc5008359444@nixpkgs.nixlore.dev>
In-Reply-To: <605311.patch.83a6f13e99c6@nixpkgs.nixlore.dev>
References: <605311@nixpkgs.nixlore.dev> <605311.patch.83a6f13e99c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605311#discussion_r5008359444
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/spook/package.nix b/pkgs/servers/home-assistant/custom-components/spook/package.nix
> @@ -32,57 +34,51 @@ buildHomeAssistantComponent (finalAttrs: {
>  
>    dependencies = [
>      cronsim
> +    skia-pathops
>    ];
>  
> +  postInstall = ''
> +    cp -r design $out/

Can we copy just `design/icons/keywords`? That should save us ~70 MB.
